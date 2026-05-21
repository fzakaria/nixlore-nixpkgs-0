From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot{,-full,-ui,-worker,-plugins}: switch to pyproject
Date: Thu, 21 May 2026 05:11:41 +0000
Message-ID: <522474.c4504997671@nixpkgs.nixlore.dev>
In-Reply-To: <522474@nixpkgs.nixlore.dev>
References: <522474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522474#issuecomment-4504997671
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nspawn container test framework seems to have been broken since staging-next was merged but once it is reverted the nixosTest is failing with the changes in this PR:

```
> bbmaster # [   14.478104] twistd[1169]: 2026-05-21T05:07:56+0000 [-] while starting BuildMaster
> bbmaster # [   14.479492] twistd[1169]:      Traceback (most recent call last):
> bbmaster # [   14.481106] twistd[1169]:        File "/nix/store/5g30zqs1w9409cds784b7c2k7mx972kj-python3-3.13.13-env/lib/python3.13/site-packages/buildbot/master.py", lie
> bbmaster # [   14.483834] twistd[1169]:          yield self.reconfigServiceWithBuildbotConfig(self.config)
> bbmaster # [   14.486273] twistd[1169]:        File "/nix/store/5g30zqs1w9409cds784b7c2k7mx972kj-python3-3.13.13-env/lib/python3.13/site-packages/twisted/internet/defer.s
> bbmaster # [   14.489049] twistd[1169]:          result = context.run(
> bbmaster # [   14.489986] twistd[1169]:        File "/nix/store/5g30zqs1w9409cds784b7c2k7mx972kj-python3-3.13.13-env/lib/python3.13/site-packages/twisted/python/failure.r
> bbmaster # [   14.493260] twistd[1169]:          return g.throw(self.value.with_traceback(self.tb))
> bbmaster # [   14.495108] twistd[1169]:        File "/nix/store/5g30zqs1w9409cds784b7c2k7mx972kj-python3-3.13.13-env/lib/python3.13/site-packages/buildbot/master.py", lig
> bbmaster # [   14.497899] twistd[1169]:          yield super().reconfigServiceWithBuildbotConfig(new_config)
> bbmaster # [   14.499892] twistd[1169]:        File "/nix/store/5g30zqs1w9409cds784b7c2k7mx972kj-python3-3.13.13-env/lib/python3.13/site-packages/twisted/internet/defer.s
> bbmaster # [   14.502978] twistd[1169]:          result = context.run(
> bbmaster # [   14.504276] twistd[1169]:        File "/nix/store/5g30zqs1w9409cds784b7c2k7mx972kj-python3-3.13.13-env/lib/python3.13/site-packages/twisted/python/failure.r
> bbmaster # [   14.507577] twistd[1169]:          return g.throw(self.value.with_traceback(self.tb))
> bbmaster # [   14.509213] twistd[1169]:        File "/nix/store/5g30zqs1w9409cds784b7c2k7mx972kj-python3-3.13.13-env/lib/python3.13/site-packages/buildbot/util/service.pg
> bbmaster # [   14.512945] twistd[1169]:          yield svc.reconfigServiceWithBuildbotConfig(new_config)
> bbmaster # [   14.514372] twistd[1169]:        File "/nix/store/5g30zqs1w9409cds784b7c2k7mx972kj-python3-3.13.13-env/lib/python3.13/site-packages/twisted/internet/defer.s
> bbmaster # [   14.517349] twistd[1169]:          result = context.run(gen.send, result)
> bbmaster # [   14.519116] twistd[1169]:        File "/nix/store/5g30zqs1w9409cds784b7c2k7mx972kj-python3-3.13.13-env/lib/python3.13/site-packages/buildbot/www/service.pyg
> bbmaster # [   14.521843] twistd[1169]:          self.setupSite(new_config)
> bbmaster # [   14.523115] twistd[1169]:        File "/nix/store/5g30zqs1w9409cds784b7c2k7mx972kj-python3-3.13.13-env/lib/python3.13/site-packages/buildbot/www/service.pye
> bbmaster # [   14.526338] twistd[1169]:          raise RuntimeError("could not find buildbot-www; is it installed?")
> bbmaster # [   14.528051] twistd[1169]:      builtins.RuntimeError: could not find buildbot-www; is it installed?
> bbmaster # [   14.529949] twistd[1169]:
```
