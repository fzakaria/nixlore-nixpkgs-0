From: "Sighery" <Sighery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncro: init at 2.4.0; init module
Date: Thu, 26 Nov 2026 20:46:40 +0000
Message-ID: <533027.c7203062188@nixpkgs.nixlore.dev>
In-Reply-To: <533027@nixpkgs.nixlore.dev>
References: <533027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533027#issuecomment-7203062188
X-GitHub-Login: Sighery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a short chat with @faukah on the Discord and he mentioned that the main issue with updating this PR was all the newer module changes. I finally had some time, and went through the v2.2.2 to v2.4.0 diff and ported the module changes as well. It's in two extra commits, and I took extra care to find all the contributors for the module changes. The two new commits (on top of faukah's, and rebased on some `master` commit from earlier this evening) are [here](https://github.com/Sighery/nixpkgs/commits/update-ncro/). Not sure if it's relevant (or GitHub even supports them), but here they are as patch files (just go to the commit URL and append `.patch` at the end to get the same thing):

[0001-ncro-2.2.2-2.4.0.patch](https://github.com/user-attachments/files/35483537/0001-ncro-2.2.2-2.4.0.patch)
[0002-nixos-ncro-update-to-2.4.0.patch](https://github.com/user-attachments/files/35483538/0002-nixos-ncro-update-to-2.4.0.patch)

Probably makes sense to merge them into the previous commits here, probably remove or rewrite the bodies and trailers, but I like to be thorough with my commit messages.

---

I have also tested the module changes on my personal laptop (system `tiber`). Changes for it are on a [temp branch/commit in my dotfiles repo](https://github.com/Sighery/dotfiles/commit/af1d9f35614344d7cb206cfba50337652ff797fb), but it was effectively just copying the whole module file, and adding `disabledModules`. That being said, my use of ncro is _really_ basic, just as a local load balancer for a few intermittent hosts. I am not using mesh or any of the other advanced features, so I cannot vouch they work as intended (I copied the changes by hand, and checked I didn't make mistakes, but something might have still slipped by me).
