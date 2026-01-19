From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.supabase-functions: init at 2.28.0
Date: Mon, 19 Jan 2026 15:32:54 +0000
Message-ID: <476532.rc2705231509@nixpkgs.nixlore.dev>
In-Reply-To: <476532.rc2702674665@nixpkgs.nixlore.dev>
References: <476532@nixpkgs.nixlore.dev> <476532.rc2702674665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476532#discussion_r2705231509
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/supabase-functions/default.nix b/pkgs/development/python-modules/supabase-functions/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "supabase_functions" ];
> +
> +  meta = {
> +    description = "Client library for Supabase Functions";
> +    homepage = "https://github.com/supabase/supabase-py";
> +    changelog = "https://github.com/supabase/supabase-py/blob/v${version}/CHANGELOG.md";

The corresponding part of the URL has to be a commit SHA / branch name / tag name, so `src.tag` is closer to what we need here than `version`. Also, if the way `src.tag` is constructed ever changes upstream, we don't have to edit it in two places (which is especially error-prone for `meta.changelog` because it's easy to overlook).

(Btw, feel free to collapse the review comments that you addressed. Non-committers like me don't seem to have the necessary permission to do that.)
