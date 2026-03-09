From: "airone01" <airone01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] junit_5: init at 5.14.4
Date: Mon, 09 Mar 2026 17:20:14 +0000
Message-ID: <496402.rc2906870155@nixpkgs.nixlore.dev>
In-Reply-To: <496402.rc2902792690@nixpkgs.nixlore.dev>
References: <496402@nixpkgs.nixlore.dev> <496402.rc2902792690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496402#discussion_r2906870155
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/junit_5/package.nix b/pkgs/by-name/ju/junit_5/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    tag = "r${finalAttrs.version}";
> +    hash = "sha256-Cg4ehX4/IVNLsQ0wr4wdRS0rNUABy9VUfwHHyHXwR3U=";
> +  };
> +
> +  mitmCache = gradle.fetchDeps {
> +    pkg = finalAttrs.finalPackage;
> +    data = ./deps.json;
> +  };

I have been using this flag but removed it in the previous force push as to prepare for a clean commit for Linux. I could not get the Gradle client and daemon to connect together, as the daemon was forking by itself. [See this commit](https://github.com/NixOS/nixpkgs/commit/edffd561776792ad57bc3adcefcb3db5c065dff7) and [the nixpkgs-review logs](https://github.com/airone01/nixpkgs-review-gha/actions/runs/22744018431/job/65963782552).
If you know a way to avoid this, I'll be glad to implement it.
