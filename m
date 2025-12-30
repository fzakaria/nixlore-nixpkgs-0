From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suricata: 7.0.10 -> 8.0.2
Date: Tue, 30 Dec 2025 09:43:22 +0000
Message-ID: <472650.rc2652620785@nixpkgs.nixlore.dev>
In-Reply-To: <472650.rc2637049896@nixpkgs.nixlore.dev>
References: <472650@nixpkgs.nixlore.dev> <472650.rc2637049896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472650#discussion_r2652620785
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/suricata/suricatasc-socket-path.patch b/pkgs/by-name/su/suricata/suricatasc-socket-path.patch
> @@ -0,0 +1,18 @@
> +diff --git a/rust/suricatasc/src/unix/main.rs b/rust/suricatasc/src/unix/main.rs
> +--- a/rust/suricatasc/src/unix/main.rs
> ++++ b/rust/suricatasc/src/unix/main.rs
> +@@ -25,14 +25,10 @@ struct Args {
> + }
> +
> + pub fn main() -> Result<(), Box<dyn std::error::Error>> {
> +-    let localstatedir = option_env!("LOCALSTATEDIR");

Hi, @kirillrdy 

This seems cleaner to me.
the values ​​were correctly passed to Rust during compilation with this change, and the test passed.

But I'll check it on my end to make sure it doesn't break anything.

Best Regards
