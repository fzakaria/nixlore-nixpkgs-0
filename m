From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/isolate: improve package option and wrapping
Date: Sun, 22 Nov 2026 17:57:02 +0000
Message-ID: <567288.rc4659269345@nixpkgs.nixlore.dev>
In-Reply-To: <567288.patch.2c89be6c3d96@nixpkgs.nixlore.dev>
References: <567288@nixpkgs.nixlore.dev> <567288.patch.2c89be6c3d96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567288#discussion_r4659269345
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/isolate.nix b/nixos/tests/isolate.nix
> @@ -3,36 +3,86 @@
> [...]
> +
> +      with subtest("finalPackage"):
> +          isolate_path = machine.succeed("realpath $(which isolate)").strip()
> +          t.assertEqual(isolate_path, "${lib.getExe finalPackage}")
> +      with subtest("package override"):
> +          overridden.succeed("test -e ${overriddenFinalPackage}/package-override-marker")
> +          isolate_path = overridden.succeed("realpath $(which isolate)").strip()
> +          t.assertEqual(isolate_path, "${lib.getExe overriddenFinalPackage}")

I do not value those tests very high, especially since reviewers are told to not allow more usages of overrideAttrs when not necessary
