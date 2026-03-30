From: "AgentElement" <AgentElement@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jai-jail: init at 0.3
Date: Mon, 30 Mar 2026 18:26:23 +0000
Message-ID: <504873.rc3011484154@nixpkgs.nixlore.dev>
In-Reply-To: <504873.rc3008216306@nixpkgs.nixlore.dev>
References: <504873@nixpkgs.nixlore.dev> <504873.rc3008216306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504873#discussion_r3011484154
X-GitHub-Login: AgentElement
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jai-jail/package.nix b/pkgs/by-name/ja/jai-jail/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  # Create the sysusers config in the output
> +  postInstall = ''
> +    mkdir -p $out/lib/sysusers.d
> +    cat > $out/lib/sysusers.d/jai.conf <<EOF
> +    u! ${finalAttrs.jaiUser} - "JAI sandbox untrusted user"
> +    EOF
> +  '';

No, you're right. I was misunderstanding the Automake; I assumed that `jai.conf` had to be manually copied to/created at the right location.
