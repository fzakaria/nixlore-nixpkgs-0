From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wpa_supplicant: Broken EAP-TLS though wpa_supplicant
Date: Wed, 28 Jan 2026 10:35:26 +0000
Message-ID: <480355.c3810478790@nixpkgs.nixlore.dev>
In-Reply-To: <480355@nixpkgs.nixlore.dev>
References: <480355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480355#issuecomment-3810478790
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some research on the NetworkManager / wpa_supplicant ecosystem and how
certificates are managed in 802.1x scenarios. The initial motivation was to add a `nixosTest` for `802.1x` as this is
currently not tested to prevent future breakage.

It turns out that `NetworkManager` and `wpa_supplicant` both support multiple ways how to supply certificates.

## NetworkManager

**keyfile, inline**

Supply data with the `blob` scheme. This may look like `ca-cert=data:;base64,LS0tLS1CRUdJTi...`.

**keyfile, path**

Supply the certificate as path, example `ca-cert=/etc/wpa_supplicant/ca.pem`.

**dbus, binary**

Supply the key material as binary.
**Important**: When the keyfile plugin is enabled (`plugins=keyfile`), `NetworkManager` will dump
this data relative to the connection profile keyfile, in a normal configuration
it would end up e.g. as `/etc/NetworkManager/system-connections/320fc3d2-ccb0-427e-8b6b-ac701ef3db83-foo.pem`.

**dbus, path**

Supply the key material as path.
`NetworkManager` will simply write that path to the keyfile (**keyfile, path**).

## wpa_supplicant

As this is just about `NetworkManager`, I only focus on `dbus`.

**dbus, binary**

Supply the key material as binary. This then only lives in-memory in `wpa_supplicant`.

**dbus, path**

wpa_supplicant receives the path, then reads from it. (reason for this issue)

## NetworkManager Clients

Most clients, such as NetworkManager GUIs will provide the `802.1x` data as paths.
I have not found an application yet that uses **dbus, binary data**.

## Combinations

Not all combinations above are possible, especially since `NetworkManager` coerces some approaches.

| Client | NetworkManager | wpa_supplicant |
|--------|-------|----------| 
**dbus, binary** | stores as **file**, coerces to **keyfile, path** | **dbus, path**
**dbus, path** | **keyfile, path** | **dbus, path**
none | **keyfile, inline** | **dbus, binary**
none | **keyfile, path** | **dbus, path**

## Implications

`NetworkManager` cannot be configured to store keyfiles as **keyfile, inline**. When it receives it via dbus it will always store it as **keyfile, path**. **dbus, binary** is coerced to **keyfile, path** by creating files (see above). Most GUI applications and clients send the data as **dbus, path**. The only approach that sends the data to wpa_supplicant as **dbus, binary** in which case `wpa_supplicant` *does not need* file system access is when `NetworkManager` uses **keyfile, inline**. It is possible to do that manually by editing the respective file or through `ensureProfiles` but it is not widely used in the ecosystem.

## Conclusion

A big improvement would be to change the behavior of `NetworkManager` when activating a connection that contains key material that is referenced using **keyfile, path** or when receiving a path via **dbus, path** without storing it first (volatile connection):
Instead of forwarding the `path` to `wpa_supplicant`, `NetworkManager` could read that `path` instead and then send the data to `wpa_supplicant` using **dbus, binary** instead. Since `NetworkManager` currently still runs as `root`, it will have access to the path, just as `wpa_supplicant` had before, however `wpa_supplicant` would not need filesystem access at all to retrieve the material.

The next logical step is to move the `read()` further left into the respective client to potentially enable a root-less `NetworkManager`.
A GUI client would then simply read the material, send it using **dbus, binary** and `NetworkManager` would then send it as **dbus, binary**. Neither `wpa_supplicant` nor `NetworkManager` would need to have the respective filesystem permissions in that case.
