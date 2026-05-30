From: "chessai-ar" <chessai-ar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: add utils to manipulate efi variables
Date: Sat, 30 May 2026 16:30:14 +0000
Message-ID: <456099.rc3329007997@nixpkgs.nixlore.dev>
In-Reply-To: <456099.patch.956eb0479ae8@nixpkgs.nixlore.dev>
References: <456099@nixpkgs.nixlore.dev> <456099.patch.956eb0479ae8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456099#discussion_r3329007997
X-GitHub-Login: chessai-ar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/efi.py b/nixos/lib/test-driver/src/test_driver/efi.py
> @@ -0,0 +1,236 @@
> [...]
> +    def create_empty(self) -> None:
> +        self._assert_stopped()
> +
> +        if os.path.exists(self.state_path):
> +            raise Exception("OVMF variables store exists")
> +
> +        with open(self.state_path, "wb") as fo:
> +            fm = io.BytesIO(b"\xff" * (528 * 1024))

528 is a magic number, please make it a well-named variable or just have a comment
