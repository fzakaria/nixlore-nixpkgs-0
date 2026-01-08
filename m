From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Inventree: init pkgs, modules
Date: Thu, 08 Jan 2026 13:41:15 +0000
Message-ID: <478011.rc2672406475@nixpkgs.nixlore.dev>
In-Reply-To: <478011@nixpkgs.nixlore.dev>
References: <478011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478011#discussion_r2672406475
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inventree/skip-checks.patch b/pkgs/by-name/in/inventree/skip-checks.patch
> @@ -0,0 +1,399 @@
> [...]
> + from zoneinfo import ZoneInfo
> + 
> + import django.core.exceptions as django_exceptions
> +@@ -716,6 +717,7 @@ class TestHelpers(TestCase):
> +         logo = helpers.getLogoImage(as_file=True)
> +         self.assertEqual(logo, f'file://{settings.STATIC_ROOT}/img/inventree.png')
> + 
> ++    @unittest.skip("skip")

Maybe maintaining this patch can be avoided by a script which takes a list of test function names to disable, and then does a replacement, along these lines:
- `test_download_image` -> `skip_test_download_image`

Everything that doesn't start with `test_` will probably not be picked up by the test runner. Alternatively you could insert a `pass` statement as the first line of each test function to disable
