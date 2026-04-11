From: "ashuramaruzxc" <ashuramaruzxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: add Krisp patcher
Date: Sat, 11 Apr 2026 09:36:37 +0000
Message-ID: <506089.rc3067848131@nixpkgs.nixlore.dev>
In-Reply-To: <506089.patch.90cdc6283e79@nixpkgs.nixlore.dev>
References: <506089@nixpkgs.nixlore.dev> <506089.patch.90cdc6283e79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506089#discussion_r3067848131
X-GitHub-Login: ashuramaruzxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/deploy-krisp.py b/pkgs/applications/networking/instant-messengers/discord/deploy-krisp.py
> @@ -0,0 +1,90 @@
> [...]
> +
> +
> +def _file_hash(path):
> +    h = hashlib.sha256()
> +    with open(path, "rb") as f:
> +        for chunk in iter(lambda: f.read(1 << 16), b""):
> +            h.update(chunk)
> +    return h.hexdigest()

Why specifically `1 << 16` (65536 or 65kb)?
