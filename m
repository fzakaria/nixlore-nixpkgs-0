From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] borgmatic: 2.1.3 -> 2.5.1; upstream fixes for tests using hardcoded /tmp/ paths
Date: Fri, 10 Apr 2026 18:54:55 +0000
Message-ID: <502188.rc3066197845@nixpkgs.nixlore.dev>
In-Reply-To: <502188@nixpkgs.nixlore.dev>
References: <502188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502188#discussion_r3066197845
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/borgmatic/fix-hardcoded-tmp-in-tests.patch b/pkgs/by-name/bo/borgmatic/fix-hardcoded-tmp-in-tests.patch
> @@ -0,0 +1,115 @@
> +--- a/tests/unit/test_logger.py
> ++++ b/tests/unit/test_logger.py
> +@@ -699,7 +699,7 @@
> +     )
> + 
> + 
> +-def test_configure_logging_to_log_file_instead_of_syslog():
> ++def test_configure_logging_to_log_file_instead_of_syslog(tmp_path):

https://docs.pytest.org/en/7.1.x/how-to/tmp_path.html#the-tmp-path-fixture

TIL
