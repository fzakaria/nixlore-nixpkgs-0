From: "eana" <eana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] context-mode: 1.0.143 -> 1.0.169, install the opencode plugin entry
Date: Fri, 16 Oct 2026 14:33:07 +0000
Message-ID: <567569.rc4295774787@nixpkgs.nixlore.dev>
In-Reply-To: <567569.rc4288240827@nixpkgs.nixlore.dev>
References: <567569@nixpkgs.nixlore.dev> <567569.rc4288240827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567569#discussion_r4295774787
X-GitHub-Login: eana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/context-mode/package.nix b/pkgs/by-name/co/context-mode/package.nix
> @@ -3,50 +3,104 @@
> [...]
> +    # wrapper is a harmless no-op if so, and a real fix if some build needs it.
> +    # TODO: drop once confirmed unnecessary, or context-mode exports a function.
> +    cat > $out/lib/context-mode/build/adapters/opencode/plugin-function.mjs <<'EOF'
> +    import plugin from "./plugin.js";
> +
> +    export default async (input) => plugin.server(input);
> +    EOF
> +

Removed. Verified opencode loads plugin.js via the named ContextModePlugin export. Its file-path loader reports failed to load plugin when a plugin throws, and it does not here, so the wrapper was never reached
