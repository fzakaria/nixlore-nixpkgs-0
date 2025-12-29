From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suricata: 7.0.10 -> 8.0.2
Date: Mon, 29 Dec 2025 23:07:30 +0000
Message-ID: <472650.rc2651916414@nixpkgs.nixlore.dev>
In-Reply-To: <472650.rc2637049896@nixpkgs.nixlore.dev>
References: <472650@nixpkgs.nixlore.dev> <472650.rc2637049896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472650#discussion_r2651916414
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

Is build that not the issue.
Try `nix-build -A nixosTests.suricata`

Without patch :
```
ids: must succeed: suricatasc -c 'iface-list' | /nix/store/qvbwz06cqra3cmlra40v0adw75j6j7wm-jq-1.8.1-bin/bin/jq .message.count
ids # Unable to connect socket to /build/suricata-command.socket: ioerror: `No such file or directory (os error 2)`
ids: output: 
!!! Test "suricata configuration test" failed with error: "command `suricatasc -c 'iface-list' | /nix/store/qvbwz06cqra3cmlra40v0adw75j6j7wm-jq-1.8.1-bin/bin/jq .message.count` failed (exit code 1)"
!!! Traceback (most recent call last):
!!!   File "<string>", line 6, in <module>
!!!     assert '1' in ids.succeed("suricatasc -c 'iface-list' | /nix/store/qvbwz06cqra3cmlra40v0adw75j6j7wm-jq-1.8.1-bin/bin/jq .message.count")
!!! 
!!! RequestedAssertionFailed: command `suricatasc -c 'iface-list' | /nix/store/qvbwz06cqra3cmlra40v0adw75j6j7wm-jq-1.8.1-bin/bin/jq .message.count` failed (exit code 1)

```
Best Regards
