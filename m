From: "mulatta" <mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextflow: fix NXF_OPTS wrapper to expand $USER at runtime
Date: Wed, 04 Mar 2026 17:01:08 +0000
Message-ID: <496139.c3998865174@nixpkgs.nixlore.dev>
In-Reply-To: <496139@nixpkgs.nixlore.dev>
References: <496139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496139#issuecomment-3998865174
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I've just tested SLURM multi-node VM test.

Tested the wrapper fix in a multi-node SLURM environment (4 VMs: dbd + controller + compute  node + submit node with NFS shared workdir).

## Setup
- SLURM 25.11 NFS-shared work directory between submit and node
- pipeline run as non-root user (`nftest`, UID 1000) with `process.executor = 'slurm'`)

All 4 jobs were submitted, scheduled, and executed on the remote compute node with the correct user identity, confirming that `$USER` expands properly at runtime 

detail: https://gist.github.com/mulatta/46d3602b5b078f8975438ff044e7e1ee
