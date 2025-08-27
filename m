From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] scx.full: 1.0.14 -> 1.0.15
Date: Wed, 27 Aug 2025 10:13:49 +0000
Message-ID: <437169.rc2303495471@nixpkgs.nixlore.dev>
In-Reply-To: <437169.patch.fc17b15c108a@nixpkgs.nixlore.dev>
References: <437169@nixpkgs.nixlore.dev> <437169.patch.fc17b15c108a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437169#discussion_r2303495471
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/scx/scx_rustscheds.nix b/pkgs/os-specific/linux/scx/scx_rustscheds.nix
> @@ -63,6 +44,7 @@ rustPlatform.buildRustPackage {
>      "--skip=compat::tests::test_struct_has_field"
>      "--skip=cpumask"
>      "--skip=topology"
> +    "--skip=proc_data::tests::test_thread_operations"

This is needed to skip a failing test for `scxtop`:
```
---- proc_data::tests::test_thread_operations stdout ----

thread 'proc_data::tests::test_thread_operations' panicked at tools/scxtop/src/proc_data.rs:262:34:
called `Result::unwrap()` on an `Err` value: File not found: /proc/44579/task/44656/stat
```
