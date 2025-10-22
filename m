From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prettier: adds lots of junk to Nix profile
Date: Wed, 22 Oct 2025 23:16:49 +0000
Message-ID: <453920.c3434499646@nixpkgs.nixlore.dev>
In-Reply-To: <453920@nixpkgs.nixlore.dev>
References: <453920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453920#issuecomment-3434499646
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason for package.json (and the other files from dist) are that `prettier.cjs` tries to import them during startup. Reordering them to be at a different location might be a good idea though. 

You could patch it to avoid this behaviour (or consider using another driver/bundld for the CLI) but that was out of scope for my initial commit. The purpose of it was more show that not all files from `dist` are required and to provide a POC for how it could be reduced partiall.
