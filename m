From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mlflow: 3.12.0 -> 3.14.0
Date: Wed, 24 Jun 2026 18:13:21 +0000
Message-ID: <532943.r4564792285@nixpkgs.nixlore.dev>
In-Reply-To: <532943@nixpkgs.nixlore.dev>
References: <532943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532943#pullrequestreview-4564792285
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think this is the wrong approach to handle failing tests. Setting an environment variable can mask future problems. Our usual way is to disable the affected tests, file an upstream bug, and add it as a comment before the disabled tests.

For mmengine, disable `tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend`  and reference  https://github.com/open-mmlab/mmengine/issues/1687

For torchtune, disable `tests/torchtune/training/test_metric_logging.py::TestMLFlowLogger` with a note pointing here. torchtune is no longer being developed.
