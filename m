From: "Arun0A" <Arun0A@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlflow: package frontend
Date: Fri, 20 Mar 2026 14:16:47 +0000
Message-ID: <501641.c4098276521@nixpkgs.nixlore.dev>
In-Reply-To: <501641@nixpkgs.nixlore.dev>
References: <501641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501641#issuecomment-4098276521
X-GitHub-Login: Arun0A
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from what I understand, this PR introduces a separate frontend build using yarn which is symlinked into the python package so that mlflow server can serve the ui.

a few questions I had while reviewing,
- since this adds a node/yarn build step, is this fully reproducible via the provided yarnOfflineCache and missingHashes? (just confirming since JS builds are quite sensitive)
- also, I noticed that mlflow server currently can't find uvicorn outside the nix repl environment, is that something we should be concerned about for users after this change, or is it considered separate from this PR?
- since the frontend is included via a symlink into `mlflow/server/js/build`, is this the expected runtime location for mlflow to detect and serve?

overall the approach seems to make sense to enable the frontend, just wanted to clarify these points.
