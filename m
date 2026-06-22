From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: add `shell_interact()` support for nspawn containers
Date: Mon, 22 Jun 2026 17:03:06 +0000
Message-ID: <512771.rc3454062849@nixpkgs.nixlore.dev>
In-Reply-To: <512771.patch.638e38563fee@nixpkgs.nixlore.dev>
References: <512771@nixpkgs.nixlore.dev> <512771.patch.638e38563fee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512771#discussion_r3454062849
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -580,6 +580,37 @@ def stop_job(self, jobname: str, user: str | None = None) -> tuple[int, str]:
>          """
>          return self.systemctl(f"stop {jobname}", user)
>  
> +    def get_tty_text(self, tty: str) -> str:

It might be misleading to have these methods here as part of both machine classes, because the `/dev/tty` and `/dev/vcs` devices will __not__ be available if such a machine is run in the sandbox. It only makes sense for interactive driver use.

This should at least appear in the doc comments.
