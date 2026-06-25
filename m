From: "gquetel" <gquetel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mlflow: 3.12.0 -> 3.14.0
Date: Thu, 25 Jun 2026 13:48:52 +0000
Message-ID: <532943.c4800032743@nixpkgs.nixlore.dev>
In-Reply-To: <532943@nixpkgs.nixlore.dev>
References: <532943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532943#issuecomment-4800032743
X-GitHub-Login: gquetel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this is the wrong approach to handle failing tests. Setting an environment variable can mask future problems. Our usual way is to disable the affected tests, file an upstream bug, and add it as a comment before the disabled tests.

Ok this makes sense regarding the env var. 

> If it turns out these programs are using deprecated features at runtime, then those packages should be marked as broken in this PR.

Regarding the status of the packages,  is broken is really appropriate ? For both of these, mlflow is used as opt-in. And even when mlflow is used, the core of the issue is specifically when codebases hardcode or force a filesystem-based mlflow tracking URI (or prefix the tracking URI with file:). After looking at the codebase:

- with mmengine, it seems that runtime usage of mlflow would work if the user provides a non-filesystem-based tracking uri. The issue comes when it is not provided, because then it defaults to the filesystem approach: https://github.com/open-mmlab/mmengine/blob/main/mmengine/visualization/vis_backend.py#L721-L730. This is production code, but again, triggered on that specific case.

- Regarding torchtune, the default for mlflow when not specifying a backend, is to use sqlite (i.e. it uses sqlite:///mlflow.db).  This default behaviour is not modified by the MLFlowLogger defined by the lib (https://github.com/meta-pytorch/torchtune/blob/bd2a0fc7c31430972728494fa01aaeeb0ebf1ba1/torchtune/training/metric_logging.py#L568). However, in the test, a fixture is provided to override this default: https://github.com/meta-pytorch/torchtune/blob/bd2a0fc7c31430972728494fa01aaeeb0ebf1ba1/tests/torchtune/training/test_metric_logging.py#L246-L255, hence the failing test. So this really is a test-only usage.

I've updated the failing test to what was requested. What do you think of the package status ? I didn't modify them, yet the "deprecated" status for torchtune seems appropriate because it indeed isn't maintained any more since july 2025.
