From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] symlinkJoin: to extendMkDerivation, enable finalAttrs
Date: Wed, 11 Feb 2026 02:46:34 +0000
Message-ID: <489233.c3881813907@nixpkgs.nixlore.dev>
In-Reply-To: <489233@nixpkgs.nixlore.dev>
References: <489233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489233#issuecomment-3881813907
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not directly related, but the usage of passAsFile in symlinkJoin was an issue for me when using structuredAttrs. I have a local fix to get around it that I could presumably rebase onto these changes, but since you're reworking this anyway: do you have an opinion on how to best get rid of the remaining passAsFile in this derivation?

1. I would prefer not to do it in this PR, though I don't think you are suggesting that I just wanted to be clear
2. Yeah, I don't think it would be that hard to make it forwards-compatible. Something like:
```nix
{
  # Do this before anything else the user can observe
  prePhases = [ "setupPaths" ] ++ args.prePhases;
  
  # export `pathPath` so it is observably the same as before
  # just instead dump it from a shell var and delete it since
  # it is not set at runtime with `passAsFile`
  setupPaths = ''
      export pathsPath="$(mktemp -u)"
      echo "$paths" > "$pathsPath"
      unset paths
    '';
}
```
That should make it so that anyone relying on `passAsFile` behavior (which they shouldn't..but hyrums law and such) won't  break. 

Though also could just make it fully `structuredAttrs` and see who breaks lol. Could be a fun experiment if nothing less.
