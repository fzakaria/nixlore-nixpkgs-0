From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aw-watcher-media-player: init at 1.1.1
Date: Tue, 28 Oct 2025 21:05:18 +0000
Message-ID: <456584.rc2471034483@nixpkgs.nixlore.dev>
In-Reply-To: <456584.patch.de4cbac5939b@nixpkgs.nixlore.dev>
References: <456584@nixpkgs.nixlore.dev> <456584.patch.de4cbac5939b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456584#discussion_r2471034483
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aw-watcher-media-player/package.nix b/pkgs/by-name/aw/aw-watcher-media-player/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    cp -R visualization $out/share/$pname/visualization
> +  '';
> +
> +  meta = with lib; {
> +    description = "Watcher of system's currently playing media for ActivityWatch";
> +    homepage = "https://github.com/2e3s/aw-watcher-media-player";
> +    license = licenses.unlicense;
> +    maintainers = with lib.maintainers; [ giggio ];

Using 'with lib;' in the meta attribute set is deprecated in nixpkgs. The 'lib' parameter is already available in the function scope. Remove 'with lib;' and use 'lib.' prefix for all library references (lib.licenses, lib.maintainers, lib.platforms).
```suggestion
  meta = {
    description = "Watcher of system's currently playing media for ActivityWatch";
    homepage = "https://github.com/2e3s/aw-watcher-media-player";
    license = lib.licenses.unlicense;
    maintainers = [ lib.maintainers.giggio ];
```
