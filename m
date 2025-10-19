From: "greedoftheendless" <greedoftheendless@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wifitui : init at 0.7.1
Date: Sun, 19 Oct 2025 09:46:55 +0000
Message-ID: <452665.c3419530111@nixpkgs.nixlore.dev>
In-Reply-To: <452665@nixpkgs.nixlore.dev>
References: <452665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452665#issuecomment-3419530111
X-GitHub-Login: greedoftheendless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I sincerely apologize for the issues that have occurred. I started working
with Nix about three months ago, and I believe some of the
errors stem from that period. I will make all the necessary corrections and
configuration updates, then perform a clean rebuild. Once everything is
fixed, we can recheck whether the package can be released. Thank you for
your understanding and patience.

On Sun, Oct 19, 2025, 4:20 AM Yohann Boniface ***@***.***>
wrote:

> ***@***.**** requested changes on this pull request.
> ------------------------------
>
> In pkgs/by-name/wi/wifitui/package.nix
> <https://github.com/NixOS/nixpkgs/pull/452665#discussion_r2442656956>:
>
> > @@ -0,0 +1,24 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub
> +}: buildGoModule rec {
> +  pname = "wifitui";
> +  version = "unstable";
> +
> +  src = fetchFromGitHub {
> +    owner = "greedoftheendless";
>
> I think i would be better to use the mainstream repository instead of your
> fork
> ⬇️ Suggested change
>
> -    owner = "greedoftheendless";
> +    owner = "shazow";
>
> ------------------------------
>
> In pkgs/by-name/wi/wifitui/package.nix
> <https://github.com/NixOS/nixpkgs/pull/452665#discussion_r2442659438>:
>
> > @@ -0,0 +1,24 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub
> +}: buildGoModule rec {
> +  pname = "wifitui";
> +  version = "unstable";
> +
> +  src = fetchFromGitHub {
> +    owner = "greedoftheendless";
> +    repo = "wifitui-nix";
> +    rev = "main";
>
> This is not reproducible, as main is going to receive many updates 😅
> In nixpkgs, we are basing things on tag whenever possible (or fixed
> commits otherwise):
> ⬇️ Suggested change
>
> -    rev = "main";
> +    tag = "v${version}";
>
> ------------------------------
>
> In pkgs/by-name/wi/wifitui/package.nix
> <https://github.com/NixOS/nixpkgs/pull/452665#discussion_r2442660498>:
>
> > @@ -0,0 +1,24 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub
> +}: buildGoModule rec {
> +  pname = "wifitui";
> +  version = "unstable";
>
> Is there any reason to not go with the current version (from last week)?
> ⬇️ Suggested change
>
> -  version = "unstable";
> +  version = "0.5.0";
>
> ------------------------------
>
> In pkgs/by-name/wi/wifitui/package.nix
> <https://github.com/NixOS/nixpkgs/pull/452665#discussion_r2442661058>:
>
> > +  fetchFromGitHub
> +}: buildGoModule rec {
> +  pname = "wifitui";
> +  version = "unstable";
> +
> +  src = fetchFromGitHub {
> +    owner = "greedoftheendless";
> +    repo = "wifitui-nix";
> +    rev = "main";
> +    hash = "sha256-pB+FmnkDfnOSD4319QP867cV9Bu8VWublEd48iTx27c=";
> +  };
> +
> +  vendorHash = "sha256-SEQPc13cefzT8SyuD3UmNtTDgcrXUGTX54SBrnOHJJw=";
> +
> +  meta = with lib; {
> +    description = "A TUI for managing Wi-Fi connections";
>
> ⬇️ Suggested change
>
> -    description = "A TUI for managing Wi-Fi connections";
> +    description = "TUI for managing Wi-Fi connections";
>
> ------------------------------
>
> In pkgs/by-name/wi/wifitui/package.nix
> <https://github.com/NixOS/nixpkgs/pull/452665#discussion_r2442661963>:
>
> > +  version = "unstable";
> +
> +  src = fetchFromGitHub {
> +    owner = "greedoftheendless";
> +    repo = "wifitui-nix";
> +    rev = "main";
> +    hash = "sha256-pB+FmnkDfnOSD4319QP867cV9Bu8VWublEd48iTx27c=";
> +  };
> +
> +  vendorHash = "sha256-SEQPc13cefzT8SyuD3UmNtTDgcrXUGTX54SBrnOHJJw=";
> +
> +  meta = with lib; {
> +    description = "A TUI for managing Wi-Fi connections";
> +    homepage = "https://github.com/greedoftheendless/wifitui-nix";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [];
>
> I think you meant to add yourself here:
> ⬇️ Suggested change
>
> -    maintainers = with maintainers; [];
> +    maintainers = with maintainers; [ greed ];
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/452665#pullrequestreview-3353858717>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/A6EAUMQPYSOTVJKDMELEKID3YK73VAVCNFSM6AAAAACJMVROVOVHI2DSMVQWIX3LMV43YUDVNRWFEZLROVSXG5CSMV3GSZLXHMZTGNJTHA2TQNZRG4>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
