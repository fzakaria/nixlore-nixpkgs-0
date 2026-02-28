From: "mattdale77" <mattdale77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Request: Include new tailscale-gnome-qs GNOME extension (successor to abandoned version)
Date: Sat, 28 Feb 2026 02:38:28 +0000
Message-ID: <495063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495063
X-GitHub-Login: mattdale77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tailscale QS Gnome extension was abandoned by it's original creator without community access to the repository. It was forked into a new repository and has community support and will be actively maintained.

OLD VERSION:
https://extensions.gnome.org/extension/6139/tailscale-qs/
https://github.com/joaophi/tailscale-gnome-qs


NEW VERSION:
https://extensions.gnome.org/extension/9193/tailscale-qs/
https://github.com/tailscale-qs/tailscale-gnome-qs

I tried to do this myself but I couldn't get it working due to a SHA mismatch. My attempted addition to pkgs/desktops/gnome/extensions/extensions.json is as follows

```
, {
  "uuid": "tailscale-gnome-qs@tailscale-qs.github.io",
  "name": "Tailscale QS",
  "pname": "tailscale-gnome-qs",
  "description": "Add Tailscale to GNOME quick settings. Fork of joaophi/tailscale-gnome-qs with continued maintenance and improvements.\n\nMake sure you set your user as tailscale operator:\nsudo tailscale set --operator=$USER",
  "link": "https://extensions.gnome.org/extension/9193/tailscale-qs/",
  "shell_version_map": {
    "49": {
      "version": "3",
      "sha256": "0h4sgg6vyf75f8v63vsadakq6p0jhfnvbrxfpp35s2g4wap7d9dp",
      "metadata": "ewogICJuYW1lIjogIlRhaWxzY2FsZSBRUyIsCiAgImRlc2NyaXB0aW9uIjogIkFkZCBUYWlsc2NhbGUgdG8gR05PTUUgcXVpY2sgc2V0dGluZ3MuIEZvcmsgb2Ygam9hb3BoaS90YWlsc2NhbGUtZ25vbWUtcXMgd2l0aCBjb250aW51ZWQgbWFpbnRlbmFuY2UgYW5kIGltcHJvdmVtZW50cy5cblxuTWFrZSBzdXJlIHlvdSBzZXQgeW91ciB1c2VyIGFzIHRhaWxzY2FsZSBvcGVyYXRvcjpcbnN1ZG8gdGFpbHNjYWxlIHNldCAtLW9wZXJhdG9yPSRVU0VSIiwKICAidXVpZCI6ICJ0YWlsc2NhbGUtZ25vbWUtcXNAdGFpbHNjYWxlLXFzLmdpdGh1Yi5pbyIsCiAgInNoZWxsLXZlcnNpb24iOiBbCiAgICAiNDUiLAogICAgIjQ2IiwKICAgICI0NyIsCiAgICAiNDgiLAogICAgIjQ5IgogIF0sCiAgInVybCI6ICJodHRwczovL2dpdGh1Yi5jb20vdGFpbHNjYWxlLXFzL3RhaWxzY2FsZS1nbm9tZS1xcyIsCiAgImdldHRleHQtZG9tYWluIjogInRhaWxzY2FsZS1nbm9tZS1xc0B0YWlsc2NhbGUtcXMuZ2l0aHViLmlvIiwKICAidmVyc2lvbiI6IDMKfQo="
    }
  }
}
```

It is supported from version 45 but I stripped it back to try and get it working.

My build attempt resulted in the following

```
nix-build -A gnomeExtensions.tailscale-gnome-qs
these 2 derivations will be built:
  /nix/store/qgy3jglsp1saz7wqj3345z6fs367wg8d-source.drv
  /nix/store/wyyr898fg7i2lv7fn61d3aa8ihcsr12y-gnome-shell-extension-tailscale-gnome-qs-3.drv
building '/nix/store/qgy3jglsp1saz7wqj3345z6fs367wg8d-source.drv'...
structuredAttrs is enabled

trying https://extensions.gnome.org/extension-data/tailscale-gnome-qstailscale-qs.github.io.v3.shell-extension.zip
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed
100  15128 100  15128   0      0  38093      0                              0
unpacking source archive /build/tailscale-gnome-qstailscale-qs.github.io.v3.shell-extension.zip
error: hash mismatch in fixed-output derivation '/nix/store/qgy3jglsp1saz7wqj3345z6fs367wg8d-source.drv':
         specified: sha256-t6V2ruLkCV3Gva7nta2DElyDp2pK72E2cuU4v817mkA=
            got:    sha256-OqNEHuRYXBrxwMy0dPYbKsQjSLbFd4ck7Qws0W0iFW8=
error: Cannot build '/nix/store/wyyr898fg7i2lv7fn61d3aa8ihcsr12y-gnome-shell-extension-tailscale-gnome-qs-3.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/x7fi5z6cgjj95f9dm46s16cp2231ik36-gnome-shell-extension-tailscale-gnome-qs-3

```

Due to my failure I wanted to request that someone else takes this on as this was my first attempt to add something to NixOS and I don't know where I went wrong

---
GitHub: https://github.com/NixOS/nixpkgs/issues/495063
