From: "varsoug" <varsoug@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn: fix proxy payload decryption
Date: Sun, 08 Nov 2026 19:27:33 +0000
Message-ID: <566311.c6726030854@nixpkgs.nixlore.dev>
In-Reply-To: <566311@nixpkgs.nixlore.dev>
References: <566311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566311#issuecomment-6726030854
X-GitHub-Login: varsoug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additional confirmation, with a couple of details not covered above:

- Reproduces on **5.0.3.0** (current nixpkgs) *and* on an upstream-source build of **5.1.0.6** that inherited this recipe. So this is not fixed by a version bump; the failing path is the key handling in the package itself.
- The PEM files here are **800 bytes** each; the keys embedded in upstream's official `AmneziaVPN_5.1.0.6_linux_x64.run` (payload extracted with 7z, no need to execute the installer) are **799 bytes**, i.e. identical content but *without* the trailing newline. This rules out "the key simply went stale upstream" — only the trailing byte differs.
- Direct check against the live payload, no VPN needed:

  ```sh
  curl -s https://s3.eu-north-1.amazonaws.com/amnezia/endpoints.json -o /tmp/ep.b64
  base64 -d /tmp/ep.b64 > /tmp/ep.bin
  # key = SHA-512 hex of the PEM; first 32 bytes = AES key, next 16 = IV
  openssl enc -aes-256-cbc -d -K "${hash:0:64}" -iv "${hash:64:32}" -in /tmp/ep.bin
  ```

  With the trailing newline: `bad decrypt`. Without it: a valid JSON array of gateway URLs.

Applied `lib.removeSuffix "\n"` to both keys locally and verified that the resulting binary embeds the 799-byte PEM and decrypts the live payload. Patch is exactly the one in this PR, so +1 from me — would be great to get it merged.
