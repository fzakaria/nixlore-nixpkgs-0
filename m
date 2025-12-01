From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chipsec: 1.10.6 -> 1.13.17
Date: Mon, 01 Dec 2025 12:41:39 +0000
Message-ID: <454660.rc2576927204@nixpkgs.nixlore.dev>
In-Reply-To: <454660.rc2573190952@nixpkgs.nixlore.dev>
References: <454660@nixpkgs.nixlore.dev> <454660.rc2573190952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454660#discussion_r2576927204
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/chipsec/log-path.diff b/pkgs/tools/security/chipsec/log-path.diff
> @@ -0,0 +1,22 @@
> [...]
> +
> +
> +@@ -158,7 +156,7 @@ class Logger:
> +         self.mytime = localtime()
> +         self.logfile = None
> +         self.ALWAYS_FLUSH = False
> +-        self.LOG_PATH = os.path.join(BASE_PATH, "logs")
> ++        self.LOG_PATH = "/tmp/chipsec"

You're probably right. Changed this to the build directory in https://github.com/NixOS/nixpkgs/pull/466799
