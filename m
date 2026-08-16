From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: honor retry deadlines and propagate OCR timeouts
Date: Sun, 16 Aug 2026 16:53:34 +0000
Message-ID: <551321.rc3792273164@nixpkgs.nixlore.dev>
In-Reply-To: <551321.patch.2e90548003fa@nixpkgs.nixlore.dev>
References: <551321@nixpkgs.nixlore.dev> <551321.patch.2e90548003fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551321#discussion_r3792273164
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/netbird.nix b/nixos/tests/netbird.nix
> @@ -68,7 +68,7 @@
>        return ret, output
>  
>      def wait_until_rcode(node, cmd, rcode=0, retries=30, **kwargs):
> -      def check_success(_last_try):
> +      def check_success(_remaining):

Hmm, there's a lot of downstream usage of this thing in other projects that we'd immediately break.
Can we introduce some backwards compat mechanism for this?
