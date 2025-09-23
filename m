From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow: upgrade to zulu25
Date: Tue, 23 Sep 2025 08:16:57 +0000
Message-ID: <444844.c3322895817@nixpkgs.nixlore.dev>
In-Reply-To: <444844@nixpkgs.nixlore.dev>
References: <444844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444844#issuecomment-3322895817
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix and gradle don't mix. I once created a Nix package which build a java program from source, and it was a royal pain.

In contrast, I just modified the package to use the bundled Temurin JDK by using `buildFHSEnv` , and it seems to work. It would require more thorough testing since it's quite a drastic change, but it looks promising. There's no longer a need to mess around with modules, so the package is simpler, and we can skip the JDK migrations.

See https://gist.github.com/emmanuelrosa/ec8a22a978a50bda5f9157edb04ff8af
