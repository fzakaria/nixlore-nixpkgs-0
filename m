From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] incus-lts: 7.0.1 -> 7.0.2
Date: Mon, 19 Oct 2026 10:05:06 +0000
Message-ID: <574882.c6264701094@nixpkgs.nixlore.dev>
In-Reply-To: <574882@nixpkgs.nixlore.dev>
References: <574882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574882#issuecomment-6264701094
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm really not quite sure yet why the apparmor adjustment is needed to make the test run.

I'm still seeing the following in the test log (but it doesn't abort the test):
```
server # [  165.368444] audit: type=1400 audit(1792403082.354:61): apparmor="DENIED" operation="open" class="file" profile="incus-calm-snake_</var/lib/incus>" name="/nix/store/m419ayyrwpqfkgazp2iyv0x7jfj973bn-cyrus-sasl-2.1.28/lib/sasl2/" pid=7284 comm=".qemu-system-x8" requested_mask="r" denied_mask="r" fsuid=0 ouid=0
server # [  164.997865] qemu-system-x86_64[7284]: looking for plugins in '/nix/store/m419ayyrwpqfkgazp2iyv0x7jfj973bn-cyrus-sasl-2.1.28/lib/sasl2', failed to open directory, error: Permission denied
```
The following doesn't work because it resolves to a different store path:
```
r ${pkgs.cyrus_sasl}/lib/sasl2/,
r ${pkgs.cyrus_sasl}/lib/sasl2/**,
```
