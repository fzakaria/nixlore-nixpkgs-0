From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vectorscan: execute popcnt instruction on machine not supporting it.
Date: Fri, 20 Nov 2026 20:05:54 +0000
Message-ID: <590951.c7049427314@nixpkgs.nixlore.dev>
In-Reply-To: <590951@nixpkgs.nixlore.dev>
References: <590951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590951#issuecomment-7049427314
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm that's not good. There should be checks within the fat binary to ensure they are not executed. I'll fix the PR I linked to try and eliminate that.

There is actually a check. The check appear to be correctly done at runtime when calling the specialised code, and does not pass. The problem is that the fat binary itself use popcnt in non-specialised code (which does not have a check)
