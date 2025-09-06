From: "scarlet-storm" <scarlet-storm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansible_2_{16,17}: fix build
Date: Sat, 06 Sep 2025 17:03:25 +0000
Message-ID: <440320.c3262630360@nixpkgs.nixlore.dev>
In-Reply-To: <440320@nixpkgs.nixlore.dev>
References: <440320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440320#issuecomment-3262630360
X-GitHub-Login: scarlet-storm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the meantime there is another approach fixing the build with #440655.

The wheel changes are already queued for ansible stable as well, so the other patch will start failing again, when there's a new release. 
https://github.com/ansible/ansible/commit/f4180a62896088b29c591ad0d965aff64c5a1694
Also I didn't like the existing replace pattern "wheel == 0.45.1" which would require a change every time the version pinning changes. The other patch also duplicates the same code in 3 places.

> The commit message there is more appropriate and does not add `coreutils` and `sed`. Need to look into the exit codes for the `sed` call.

sed exit code will be zero. What is the ideal behaviour we would like ? I felt like these changes were consistent with the existent script that was replacing the setuptools dependency and extending the same to wheel, but without the exit 2 when there are no matches.
