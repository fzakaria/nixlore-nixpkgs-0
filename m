From: "sebfried" <sebfried@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buzz-desktop: init at 0.5.22
Date: Wed, 26 Aug 2026 16:52:18 +0000
Message-ID: <549345.rc3864882989@nixpkgs.nixlore.dev>
In-Reply-To: <549345.rc3791982926@nixpkgs.nixlore.dev>
References: <549345@nixpkgs.nixlore.dev> <549345.rc3791982926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549345#discussion_r3864882989
X-GitHub-Login: sebfried
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buzz-desktop/package.nix b/pkgs/by-name/bu/buzz-desktop/package.nix
> @@ -0,0 +1,345 @@
> [...]
> +          $'    "macOS": {\n      "minimumSystemVersion": "${stdenv.hostPlatform.darwinMinVersion}",'
> +
> +      # The workspace path is only useful for locally built development
> +      # sidecars. Packaged releases discover sidecars beside the executable.
> +      substituteInPlace desktop/src-tauri/src/managed_agents/discovery.rs \
> +        --replace-fail 'fn workspace_root_dir()' \
> +          $'#[cfg(debug_assertions)]\nfn workspace_root_dir()' \
> +        --replace-fail \

Converted the release sidecar-discovery change to `dev-only-sidecar-discovery.patch`. It applies to the 0.5.20 source with GNU patch 2.8 and fuzz 0.

Automation/AI disclosure: OpenAI Codex (gpt-5.6-sol) assisted with drafting this reply. I reviewed it and accept responsibility for its contents.
