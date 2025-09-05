From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI: Prevent accidentally removing attrs without alias
Date: Fri, 05 Sep 2025 18:39:43 +0000
Message-ID: <440457.c3259389158@nixpkgs.nixlore.dev>
In-Reply-To: <440457@nixpkgs.nixlore.dev>
References: <440457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440457#issuecomment-3259389158
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My naive approach would involve not changing eval and creating a separate check instead - we still want to disallow aliases in eval, so IMO we don't want to change that check.

Rather, we'd want to be able to distinguish between three states: regular attribute, deprecated alias, and removed, and disallow transition between the regular attribute to removed states.
