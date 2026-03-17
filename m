From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Tue, 17 Mar 2026 20:57:29 +0000
Message-ID: <500271.c4077966710@nixpkgs.nixlore.dev>
In-Reply-To: <500271@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#issuecomment-4077966710
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the changes I mentioned were mainly the removal of the `mailPlugins` & `sieve.*` options, as I think all of these can be replaced by `settings.*`, but I see you've already taken care of that :)

As far as I can see, the `services.dovecot2.sieve.*` options are still around - yet only `sieve.pipeBins` for >=2.4 (the others are gated behind `mkIf isPre24` & have assertions):

```nix
  allSieveSettings = mkMerge [
    sieveScriptSettings
    {
      sieve_pipe_bin_dir =
        mkIf (cfg.sieve.pipeBins != [ ]) # .
          sievePipeBinScriptDirectory;
    }
    (mkIf isPre24 imapSieveMailboxSettings)
    (mkIf isPre24 {
      sieve_plugins =
        mkIf (cfg.sieve.plugins != [ ]) # .
          (concatStringsSep " " cfg.sieve.plugins);
      sieve_extensions =
        mkIf (cfg.sieve.extensions != [ ]) # .
          (concatMapStringsSep " " (el: "+${el}") cfg.sieve.extensions);
      sieve_global_extensions =
        mkIf (cfg.sieve.globalExtensions != [ ]) # .
          (concatMapStringsSep " " (el: "+${el}") cfg.sieve.globalExtensions);
    })
```

Can't we just direct users to `dovecot2.settings.sieve_pipe_bin_dir` and remove the `services.dovecot2.sieve.*` options for 2.4? See https://doc.dovecot.org/2.4.0/core/summaries/settings.html#sieve_pipe_bin_dir

some questions:
- I seem to recall this branch having an `extraConfig` option at some point: do we still want this as an 'escape hatch' / in case someone thinks of something that cannot be done via `settings`?
- that one regex filter was changed (it used to be `builtins.match "[[]definition .*[]].*" name` iirc) - if that's intentional then all good, just wanted to make sure (I can't immediately figure out how I tested this in `nix repl`)

I will try to update my server to this PR tomorrow or so, though everything looks good so far!
