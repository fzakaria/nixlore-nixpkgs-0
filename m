From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] frigate: migrate from tensorflow to ai-edge-litert
Date: Thu, 15 Jan 2026 16:36:49 +0000
Message-ID: <480163.rc2695140162@nixpkgs.nixlore.dev>
In-Reply-To: <480163.rc2695035155@nixpkgs.nixlore.dev>
References: <480163@nixpkgs.nixlore.dev> <480163.rc2695035155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480163#discussion_r2695140162
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.editorconfig b/.editorconfig
> @@ -64,6 +64,9 @@ insert_final_newline = unset
>  end_of_line = unset
>  trim_trailing_whitespace = unset
>  
> +[*.json]
> +insert_final_newline = unset

Because `json.dump()` does not add a final newline and other encoders might also not do that. Either way we should not require it and I created that commit in response to a discussion with the nixpkgs-ci team.
