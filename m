From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chartdb: init at 1.19.0
Date: Tue, 23 Dec 2025 01:41:59 +0000
Message-ID: <473469.rc2641682777@nixpkgs.nixlore.dev>
In-Reply-To: <473469.patch.d5b46bfdb487@nixpkgs.nixlore.dev>
References: <473469@nixpkgs.nixlore.dev> <473469.patch.d5b46bfdb487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473469#discussion_r2641682777
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chartdb/package.nix b/pkgs/by-name/ch/chartdb/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Open-source database diagrams editor";
> +    longDescription = "Database diagrams editor that allows you to visualize and design your DB with a single query";
> +    homepage = "https://${name}.io/";

Using the variable `name` in the homepage URL instead of `pname`. If switching to `buildNpmPackage rec` pattern, this should reference `pname` to maintain consistency with the package name.
```suggestion
    homepage = "https://${pname}.io/";
```
