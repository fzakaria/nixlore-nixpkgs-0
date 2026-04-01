From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2modman: rip out update banner component from build
Date: Wed, 01 Apr 2026 12:17:30 +0000
Message-ID: <505459.r4043775482@nixpkgs.nixlore.dev>
In-Reply-To: <505459@nixpkgs.nixlore.dev>
References: <505459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505459#pullrequestreview-4043775482
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello there, thanks for addressing this issue!. I might look more into upstreaming an `env` variable to make the manager not check for updates but this is a to-do for future us. The changes LGTM. I verified that the banner is indeed hidden and doesn't interrupt the user anymore. Everything looks good on a technical level. I have some suggestions though, but they are not required: 
- It's probably better to put modifications of the source into `postPatch` instead of the `buildPhase` since it isn't required for the build but just modifies the source. 
- We don't need to additionally remove the `ManagerUpdateBanner.vue` file since it already gets overridden by the second command.
