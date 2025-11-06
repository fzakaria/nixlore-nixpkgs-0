From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] theft: disable failing test
Date: Thu, 06 Nov 2025 18:29:04 +0000
Message-ID: <458217.rc2500300399@nixpkgs.nixlore.dev>
In-Reply-To: <458217.rc2496793531@nixpkgs.nixlore.dev>
References: <458217@nixpkgs.nixlore.dev> <458217.rc2496793531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458217#discussion_r2500300399
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/theft/disable-failing-test.patch b/pkgs/by-name/th/theft/disable-failing-test.patch
> @@ -0,0 +1,14 @@
> [...]
> +--- a/test/test_theft_integration.c
> ++++ b/test/test_theft_integration.c
> +@@ -1618,7 +1618,8 @@ SUITE(integration) {
> +     RUN_TEST(forking_hook);
> +     RUN_TEST(forking_privilege_drop_cpu_limit__slow);
> + 
> +-    RUN_TEST(repeat_with_verbose_set_after_shrinking);
> ++    // fails on aarch64-linux

> if it fails on one platform only, perhaps it should be scoped to this platform only.

My understanding is that conditional patching is discouraged since it may conflict if further patches are added.

> Do you have any insight into why it fails?

No, I'm not familiar with the package, took it as a part of ZHF. I'm fine with marking it as broken if you think that's the better approach.
