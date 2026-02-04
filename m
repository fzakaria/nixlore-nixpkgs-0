From: "mulatta" <mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextflow: 24.08.0-edge -> 25.10.2
Date: Wed, 04 Feb 2026 06:40:51 +0000
Message-ID: <479574.c3845664625@nixpkgs.nixlore.dev>
In-Reply-To: <479574@nixpkgs.nixlore.dev>
References: <479574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479574#issuecomment-3845664625
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@apraga Regarding the "unset user" issue you mentioned, i looked into it and found that current wrapper uses `--set` which wraps the value in single quotes

```
# actual wrapper output:
export NXF_OTPS='-Duser.name=${USER}'
```

This means `${USER}` is passed as a literal string to java, regardless of wheter USER is set or not. it's not a sandboxing issue - it's a `makeWrapper --set` quoting issue. 

I've tested this with:
`--run 'export NXF_OPTS="-Duser.name''${USER:-$(id -un)}"'`
instead of `--set NXF_OPTS` 

and it works as follows:
```
❯ env -u USER bash -c 'eval "$(grep NXF_OPTS $(which nextflow))"; echo "$NXF_OPTS"'
-Duser.name=seungwon
```

Could you share how to reproduce the failure on Slurm? you may open issue for this failure. Specifically, what error message did you see after 10+ min jobs? and was it a nextflow error or a slurm rejection?

My hypothesis is that nextflow passes the literal `${USER}` string as the job owner when submitting to slurm via sbatch.

Either way, i think we should merge the version update first and track this wrapper fix as a separate issue/PR, since it's a pre-existing bug unrelated to the version bump. What do you think?
