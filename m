From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Nixos test driver: Use ty and ruff instead of mypy and pyflakes on test scripts
Date: Fri, 01 May 2026 13:59:11 +0000
Message-ID: <509615.rc3173449354@nixpkgs.nixlore.dev>
In-Reply-To: <509615.patch.18eae4ef102c@nixpkgs.nixlore.dev>
References: <509615@nixpkgs.nixlore.dev> <509615.patch.18eae4ef102c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509615#discussion_r3173449354
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/scion/freestanding-deployment/default.nix b/nixos/tests/scion/freestanding-deployment/default.nix
> @@ -141,27 +141,33 @@ in
> [...]
> -      machines = [scion01, scion02, scion03, scion04, scion05]
> +      machines: list[QemuMachine] = [scion01, scion02, scion03, scion04, scion05]
> +      vms = [
> +          m for m in machines
> +          if isinstance(m, QemuMachine)
> +      ]
> +      if len(vms) != len(machines):
> +          raise Exception("One or more machines were not of type VM")

With

```diff
diff --git a/nixos/tests/scion/freestanding-deployment/default.nix b/nixos/tests/scion/freestanding-deployment/default.nix
index 3019812e8485..96345b993044 100644
--- a/nixos/tests/scion/freestanding-deployment/default.nix
+++ b/nixos/tests/scion/freestanding-deployment/default.nix
@@ -141,13 +141,7 @@ in
     # python
     ''
       # List of AS instances
-      machines: list[QemuMachine] = [scion01, scion02, scion03, scion04, scion05]
-      vms = [
-          m for m in machines
-          if isinstance(m, QemuMachine)
-      ]
-      if len(vms) != len(machines):
-          raise Exception("One or more machines were not of type VM")
+      vms = [scion01, scion02, scion03, scion04, scion05]
 
       # Functions to avoid many for loops
       def start(allow_reboot=False):
```

The driver still builds for me.

I'd prefer a removal of this diff. Otherwise I'd be curious in the motivation for that.
