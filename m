From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.sentencepiece: fix segfault on import for darwin
Date: Sun, 14 Dec 2025 18:29:50 +0000
Message-ID: <470582.c3651791495@nixpkgs.nixlore.dev>
In-Reply-To: <470582@nixpkgs.nixlore.dev>
References: <470582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470582#issuecomment-3651791495
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > A note for other reviewers: set SPM_ENABLE_SHARED=OFF disables building shared libraries. We may be able to revert this once the upstream error is fixed: [google/sentencepiece#1145](https://github.com/google/sentencepiece/issues/1145) and [google/sentencepiece#1150](https://github.com/google/sentencepiece/issues/1150)
> 
> @sarahec Yesterday I was trying to understand how you link these two bugs with the segmentation fault here and I couldn't. I am not at the moment convinced these are related. Could you please clarify why you think they are?

The failure modes are identical, not just on the surface but in the stack traces. (See the GDB trace in https://github.com/google/sentencepiece/issues/1145#issuecomment-3302094326 and the Console trace you shared. Both follow the same path to accessing address 0). The maintainer jumped on the warnings as the likely problem fairly quickly (https://github.com/google/sentencepiece/issues/1145#issuecomment-3303337817) and filed '1150.

That all leads me to think that '1145 identifies the problem. It could still be wrong, or our environment adds a problem with dynamic linking. If the issue isn't the warning messages, '1150 will fail to fix the problem initially and would (hopefully) identify the actual issue.

P.S. In any case, linking these two bugs gives us a trail back to whatever they discover. We can look back on the next update to see if we need to make additional changes.
