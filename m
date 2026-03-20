From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlflow: package frontend
Date: Fri, 20 Mar 2026 15:21:51 +0000
Message-ID: <501641.c4098982934@nixpkgs.nixlore.dev>
In-Reply-To: <501641@nixpkgs.nixlore.dev>
References: <501641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501641#issuecomment-4098982934
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * since this adds a node/yarn build step, is this fully reproducible via the provided yarnOfflineCache and missingHashes? (just confirming since JS builds are quite sensitive)

I ran `nix-build -A python3Packages.mlflow.frontend --check` just now and it succeeded. I think that means it's fully reproducible?

>     * also, I noticed that mlflow server currently can't find uvicorn outside the nix repl environment, is that something we should be concerned about for users after this change, or is it considered separate from this PR?

It's been an issue for a long time, it's separate from this PR.

>     * since the frontend is included via a symlink into `mlflow/server/js/build`, is this the expected runtime location for mlflow to detect and serve?

Yes, this is where I found it when I installed mlflow using pip. I also verified that it serves the frontend.
