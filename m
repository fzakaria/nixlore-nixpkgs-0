From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bruno: nixpkgs version looks different compared to downloaded appimage
Date: Wed, 14 Jan 2026 00:44:19 +0000
Message-ID: <479819.c3747172117@nixpkgs.nixlore.dev>
In-Reply-To: <479819@nixpkgs.nixlore.dev>
References: <479819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479819#issuecomment-3747172117
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your report, I'm having some problems reproducing it.

## bruno from nixpkgs

I started bruno from latest nixpkgs: `nix run nixpkgs/master#bruno`
Created a collection and added some requests to it:

https://github.com/user-attachments/assets/49b387b7-7db8-4e1f-80eb-d0df835e60ba

When right clicking the collection and selecting run, it says it's about to run 3 requests, as expected:

https://github.com/user-attachments/assets/fb65d512-658b-4fe0-af96-188fd610e425

## bruno from upstream

Downloaded the AppImage that you linked and started it with `nix run nixpkgs#appimage-run ~/Downloads/bruno_3.0.2_x86_64_linux.AppImage`.

Created a similar collection and clicked on run, got 3 requests again:

https://github.com/user-attachments/assets/aa99f06c-1333-4a7f-a583-2a6f907a0d77

## questions

Why do I get new *tab* for the Runner, but you get a *popup* with different buttons? I just right clicked the collection then clicked on Run.
Should I add more requests to reproduce it?
Can you show your collection (if it contains sensitive data, censor them of course, just to get an idea how many requests you have)?
Maybe the content of the request matters? I used https://jsonplaceholder.typicode.com/todos/1 (and /2, /3) for both distributions.
Why is the layout different for me? For nixpkgs one I have the "You have 3 requests..." text at the top, while for upstream it's at the bottom.

The main difference between our distribution and upstream's is we disabled telemetry because [we can't build it otherwise](https://github.com/usebruno/bruno/issues/3689), but I doubt it is related. It's possible that there are other differences, when updating, the non-trivial changes we usually make is building newly introduced npm packages. We don't build all npm packages, only that seems to be neccessary for the application to correctly work, but we don't know any regressions caused by this.
