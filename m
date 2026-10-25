From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: catch QMP disconnect while waiting
Date: Sun, 25 Oct 2026 18:31:20 +0000
Message-ID: <556301.rc4371916433@nixpkgs.nixlore.dev>
In-Reply-To: <556301.patch.a0a53d36ef2a@nixpkgs.nixlore.dev>
References: <556301@nixpkgs.nixlore.dev> <556301.patch.a0a53d36ef2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556301#discussion_r4371916433
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/tests/machine/test_qmp.py b/nixos/lib/test-driver/src/tests/machine/test_qmp.py
> @@ -0,0 +1,177 @@
> [...]
> +        return json.loads(self.reader.readline())
> +
> +    def close(self) -> None:
> +        self.reader.close()
> +        self.sock.close()
> +
> +
> +def respond_once(

Isn't this a bit of a misnomer if you can specify multiple responses?
