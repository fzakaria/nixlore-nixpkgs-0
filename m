From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonar: init at 0.2.9
Date: Thu, 16 Apr 2026 22:43:27 +0000
Message-ID: <501774.rc3096802306@nixpkgs.nixlore.dev>
In-Reply-To: <501774.patch.3742450c091f@nixpkgs.nixlore.dev>
References: <501774@nixpkgs.nixlore.dev> <501774.patch.3742450c091f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501774#discussion_r3096802306
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sonar/package.nix b/pkgs/by-name/so/sonar/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  meta = with lib; {
> +    description = "CLI tool for inspecting and managing services listening on localhost ports";
> +    homepage = "https://github.com/RasKrebs/sonar";
> +    changelog = "https://github.com/RasKrebs/sonar/releases/tag/v${version}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ pbek ];
> +    mainProgram = "sonar";
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
  meta = {
    description = "CLI tool for inspecting and managing services listening on localhost ports";
    homepage = "https://github.com/RasKrebs/sonar";
    changelog = "https://github.com/RasKrebs/sonar/releases/tag/v${version}";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ pbek ];
    mainProgram = "sonar";
    platforms = with lib.platforms; linux ++ darwin;
```
