From: "oenu" <oenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.116 -> 1.118.1
Date: Tue, 05 May 2026 14:37:42 +0000
Message-ID: <516615.c4380315820@nixpkgs.nixlore.dev>
In-Reply-To: <516615@nixpkgs.nixlore.dev>
References: <516615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516615#issuecomment-4380315820
X-GitHub-Login: oenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mihem Thank you for your contribution! Yeah it is widely used but a lot of people tend to end up using insiders with bodge scripts to make the sha checks pass. 

The update script is at `./pkgs/applications/editors/vscode/update-vscode.sh` relative to the repo root (you can run it with that command assuming you are on a POSIX terminal). It looks like the issue is specifically with how we are parsing version numbers, we are not accounting for a leading v in the number (when I was last updating that script it never failed n this way, not sure why the github endpoint is now serving v0.45 but its breaking for us). If you wanted to include a fix for that in this PR Id be happy to approve. 

My gut says something like 

```diff
-  latestVersion=$(curl --fail --silent https://api.github.com/repos/Microsoft/vscode/releases | jq --raw-output 'map(select(.prerelease==false)) | .[].tag_name' | sort -V | tail -n1)
+  latestVersion=$(curl --fail --silent https://api.github.com/repos/Microsoft/vscode/releases | jq --raw-output 'map(select(.prerelease==false)) | .[].tag_name' | grep -E '^[0-9]+\.[0-9]+(\.[0-9]+)?$' | sort -V | tail -n1)
 ```
 at line 15 would be an effective workaround.

Id suggest temporarily reverting and stashing your changes, put in a fix for the update script and then see if it runs well on your machine.


There is a bot that eventually does an update, but the new release cadence (and my own use of a mac (nix darwin of course (but with vscode installed direct due to enterprise policy))) has lead to less activity on my own part in pushing updates
