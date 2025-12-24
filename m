From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: 1.123.5 -> 2.1.4
Date: Wed, 24 Dec 2025 07:33:44 +0000
Message-ID: <472698.c3688945872@nixpkgs.nixlore.dev>
In-Reply-To: <472698@nixpkgs.nixlore.dev>
References: <472698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472698#issuecomment-3688945872
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KenMacD, I think it's because the runner expects `venv` present as well: https://github.com/n8n-io/n8n/blob/5b5867fd53941bf210beb0e5561ceffba795271e/packages/cli/src/task-runners/task-runner-process-py.ts#L82-L85. Here's the message builder for the error you got: https://github.com/n8n-io/n8n/blob/5b5867fd53941bf210beb0e5561ceffba795271e/packages/cli/src/task-runners/errors/missing-requirements.error.ts#L14

We probably need to install `venv` into `@n8n/task-runner-python` somehow 🤔 
But also `uv` is used to build the python runner container: https://github.com/n8n-io/n8n/blob/5b5867fd53941bf210beb0e5561ceffba795271e/docker/images/runners/Dockerfile#L62-L75, so it might be more involved...
