From: "koffydrop" <koffydrop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: add Krisp patcher
Date: Thu, 07 May 2026 08:52:34 +0000
Message-ID: <506089.rc3200130760@nixpkgs.nixlore.dev>
In-Reply-To: <506089.patch.90cdc6283e79@nixpkgs.nixlore.dev>
References: <506089@nixpkgs.nixlore.dev> <506089.patch.90cdc6283e79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506089#discussion_r3200130760
X-GitHub-Login: koffydrop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/deploy-krisp.py b/pkgs/applications/networking/instant-messengers/discord/deploy-krisp.py
> @@ -0,0 +1,192 @@
> [...]
> +    def repair() -> None:
> +        with lock:
> +            deploy(dest, quiet=True, verify_node=False)
> +            register(manifest, create=False)
> +
> +    class Handler(FileSystemEventHandler):
> +        def on_any_event(self, event) -> None:
> +            repair()

https://github.com/NixOS/nixpkgs/pull/506089#issuecomment-4385212467

From what I gathered this happens because `deploy` and `register` fire filesystem events which in turn calls them again nonstop.
Changing this to `on_modified` (probably any event different than open) seems to fix it but I'm not sure which event we're really supposed to be looking for.
