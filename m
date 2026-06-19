From: "gquetel" <gquetel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mlflow: 3.12.0 -> 3.14.0
Date: Fri, 19 Jun 2026 12:41:36 +0000
Message-ID: <532943.c4751645273@nixpkgs.nixlore.dev>
In-Reply-To: <532943@nixpkgs.nixlore.dev>
References: <532943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532943#issuecomment-4751645273
X-GitHub-Login: gquetel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are they just changing defaults, or do they have plans to deprecate and remove `MLFLOW_ALLOW_FILE_STORE`?

The default has already been changed to sqlite backend some time ago (mlflow 3.7 based on their changelog). The filesystem approach is being deprecated and in 3.13, they bumped the deprecation warning to an error. The env variable allows to opt out of the error but ultimately, packages should move towards other backends. It seems that the filesystem backend and the env will be kept but not under active dev: https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store/#continue-using-the-filesystem-backend. 

I'll let you decide about the action to take base on that, I am not fully familiar with nixpkgs/OSS's best practices.
