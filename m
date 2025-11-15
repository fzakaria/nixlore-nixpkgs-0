From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cachix on darwin
Date: Sat, 15 Nov 2025 08:29:16 +0000
Message-ID: <461651.c3536203369@nixpkgs.nixlore.dev>
In-Reply-To: <461651@nixpkgs.nixlore.dev>
References: <461651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461651#issuecomment-3536203369
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems hercules has the same problem:
```
hercules-ci-agent> Running phase: buildPhase
hercules-ci-agent> Preprocessing library for hercules-ci-agent-0.10.7...
hercules-ci-agent> Building library for hercules-ci-agent-0.10.7...
hercules-ci-agent> [ 1 of 36] Compiling Data.Conduit.Extras ( src/Data/Conduit/Extras.hs, dist/build/Data/Conduit/Extras.o, dist/build/Data/Conduit/Extras.dyn_o )
hercules-ci-agent> [ 2 of 36] Compiling Data.Conduit.Katip.Orphans ( src/Data/Conduit/Katip/Orphans.hs, dist/build/Data/Conduit/Katip/Orphans.o, dist/build/Data/Conduit/Katip/Orphans.dyn_o )
hercules-ci-agent> [ 3 of 36] Compiling Data.Fixed.Extras ( src/Data/Fixed/Extras.hs, dist/build/Data/Fixed/Extras.o, dist/build/Data/Fixed/Extras.dyn_o )
hercules-ci-agent> [ 4 of 36] Compiling Data.Time.Extras ( src/Data/Time/Extras.hs, dist/build/Data/Time/Extras.o, dist/build/Data/Time/Extras.dyn_o )
hercules-ci-agent> [ 5 of 36] Compiling Hercules.Agent.Binary ( src/Hercules/Agent/Binary.hs, dist/build/Hercules/Agent/Binary.o, dist/build/Hercules/Agent/Binary.dyn_o )
hercules-ci-agent> [ 6 of 36] Compiling Hercules.Agent.Conduit ( src/Hercules/Agent/Conduit.hs, dist/build/Hercules/Agent/Conduit.o, dist/build/Hercules/Agent/Conduit.dyn_o )
hercules-ci-agent> [ 7 of 36] Compiling Hercules.Agent.NixFile.GitSource ( src/Hercules/Agent/NixFile/GitSource.hs, dist/build/Hercules/Agent/NixFile/GitSource.o, dist/build/Hercules/Agent/NixFile/GitSource.dyn_o )
hercules-ci-agent> [ 8 of 36] Compiling Hercules.Agent.NixFile.CiNixArgs ( src/Hercules/Agent/NixFile/CiNixArgs.hs, dist/build/Hercules/Agent/NixFile/CiNixArgs.o, dist/build/Hercules/Agent/NixFile/CiNixArgs.dyn_o )
hercules-ci-agent> [ 9 of 36] Compiling Hercules.Agent.NixFile.HerculesCIArgs ( src/Hercules/Agent/NixFile/HerculesCIArgs.hs, dist/build/Hercules/Agent/NixFile/HerculesCIArgs.o, dist/build/Hercules/Agent/NixFile/HerculesCIArgs.dyn_o )
hercules-ci-agent> [10 of 36] Compiling Hercules.Agent.NixFile ( src/Hercules/Agent/NixFile.hs, dist/build/Hercules/Agent/NixFile.o, dist/build/Hercules/Agent/NixFile.dyn_o )
hercules-ci-agent> <no location info>: error:
hercules-ci-agent>     dlopen(/nix/store/95aqphig9ghvf8vk3ax7k806iy7zsans-hercules-ci-agent-0.10.7/lib/links/libnixflake.dylib, 0x0005): Symbol not found: __ZN3nix14DerivedPathMapINSt3__13setINS1_12basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEENS1_4lessIS8_EENS6_IS8_EEEEE10ensureSlotERKNS_17SingleDerivedPathE
hercules-ci-agent>   Referenced from: <10DA9305-529A-3BAA-AA45-0DCAF63275F0> /nix/store/anfq16cq9qki033324cl26w80ngn0ska-nix-2.28.5/lib/libnixexpr.dylib
hercules-ci-agent>   Expected as weak-def export from some loaded dylib
hercules-ci-agent> 
hercules-ci-agent> [11 of 36] Compiling Hercules.Agent.NixPath ( src/Hercules/Agent/NixPath.hs, dist/build/Hercules/Agent/NixPath.o, dist/build/Hercules/Agent/NixPath.dyn_o )
hercules-ci-agent> [12 of 36] Compiling Hercules.Agent.Producer ( src/Hercules/Agent/Producer.hs, dist/build/Hercules/Agent/Producer.o, dist/build/Hercules/Agent/Producer.dyn_o )
hercules-ci-agent> [13 of 36] Compiling Hercules.Agent.STM ( src/Hercules/Agent/STM.hs, dist/build/Hercules/Agent/STM.o, dist/build/Hercules/Agent/STM.dyn_o )
hercules-ci-agent> [14 of 36] Compiling Hercules.Agent.Sensitive ( src/Hercules/Agent/Sensitive.hs, dist/build/Hercules/Agent/Sensitive.o, dist/build/Hercules/Agent/Sensitive.dyn_o )
hercules-ci-agent> [15 of 36] Compiling Hercules.Agent.Socket ( src/Hercules/Agent/Socket.hs, dist/build/Hercules/Agent/Socket.o, dist/build/Hercules/Agent/Socket.dyn_o )
hercules-ci-agent> [16 of 36] Compiling Hercules.Agent.WorkerProtocol.Command.Build ( src/Hercules/Agent/WorkerProtocol/Command/Build.hs, dist/build/Hercules/Agent/WorkerProtocol/Command/Build.o, dist/build/Hercules/Agent/WorkerProtocol/Command/Build.dyn_o )
hercules-ci-agent> [17 of 36] Compiling Hercules.Agent.WorkerProtocol.Command.BuildResult ( src/Hercules/Agent/WorkerProtocol/Command/BuildResult.hs, dist/build/Hercules/Agent/WorkerProtocol/Command/BuildResult.o, dist/build/Hercules/Agent/WorkerProtocol/Command/BuildResult.dyn_o )
hercules-ci-agent> [18 of 36] Compiling Hercules.Agent.WorkerProtocol.Event.Attribute ( src/Hercules/Agent/WorkerProtocol/Event/Attribute.hs, dist/build/Hercules/Agent/WorkerProtocol/Event/Attribute.o, dist/build/Hercules/Agent/WorkerProtocol/Event/Attribute.dyn_o )
hercules-ci-agent> [19 of 36] Compiling Hercules.Agent.WorkerProtocol.Event.AttributeError ( src/Hercules/Agent/WorkerProtocol/Event/AttributeError.hs, dist/build/Hercules/Agent/WorkerProtocol/Event/AttributeError.o, dist/build/Hercules/Agent/WorkerProtocol/Event/AttributeError.dyn_o )
hercules-ci-agent> [20 of 36] Compiling Hercules.Agent.WorkerProtocol.Event.AttributeIFD ( src/Hercules/Agent/WorkerProtocol/Event/AttributeIFD.hs, dist/build/Hercules/Agent/WorkerProtocol/Event/AttributeIFD.o, dist/build/Hercules/Agent/WorkerProtocol/Event/AttributeIFD.dyn_o )
hercules-ci-agent> [21 of 36] Compiling Hercules.Agent.WorkerProtocol.Orphans ( src/Hercules/Agent/WorkerProtocol/Orphans.hs, dist/build/Hercules/Agent/WorkerProtocol/Orphans.o, dist/build/Hercules/Agent/WorkerProtocol/Orphans.dyn_o )
hercules-ci-agent> [22 of 36] Compiling Hercules.Agent.WorkerProtocol.OutputInfo ( src/Hercules/Agent/WorkerProtocol/OutputInfo.hs, dist/build/Hercules/Agent/WorkerProtocol/OutputInfo.o, dist/build/Hercules/Agent/WorkerProtocol/OutputInfo.dyn_o )
hercules-ci-agent> [23 of 36] Compiling Hercules.Agent.WorkerProtocol.Event.BuildResult ( src/Hercules/Agent/WorkerProtocol/Event/BuildResult.hs, dist/build/Hercules/Agent/WorkerProtocol/Event/BuildResult.o, dist/build/Hercules/Agent/WorkerProtocol/Event/BuildResult.dyn_o )
hercules-ci-agent> [24 of 36] Compiling Hercules.Agent.Store ( src/Hercules/Agent/Store.hs, dist/build/Hercules/Agent/Store.o, dist/build/Hercules/Agent/Store.dyn_o )
hercules-ci-agent> [25 of 36] Compiling Hercules.Agent.WorkerProtocol.ViaJSON ( src/Hercules/Agent/WorkerProtocol/ViaJSON.hs, dist/build/Hercules/Agent/WorkerProtocol/ViaJSON.o, dist/build/Hercules/Agent/WorkerProtocol/ViaJSON.dyn_o )
hercules-ci-agent> [26 of 36] Compiling Hercules.Agent.WorkerProtocol.Event ( src/Hercules/Agent/WorkerProtocol/Event.hs, dist/build/Hercules/Agent/WorkerProtocol/Event.o, dist/build/Hercules/Agent/WorkerProtocol/Event.dyn_o )
hercules-ci-agent> [27 of 36] Compiling Hercules.Agent.WorkerProtocol.Command.Eval ( src/Hercules/Agent/WorkerProtocol/Command/Eval.hs, dist/build/Hercules/Agent/WorkerProtocol/Command/Eval.o, dist/build/Hercules/Agent/WorkerProtocol/Command/Eval.dyn_o )
hercules-ci-agent> [28 of 36] Compiling Hercules.Agent.WorkerProtocol.WorkerConfig ( src/Hercules/Agent/WorkerProtocol/WorkerConfig.hs, dist/build/Hercules/Agent/WorkerProtocol/WorkerConfig.o, dist/build/Hercules/Agent/WorkerProtocol/WorkerConfig.dyn_o )
hercules-ci-agent> [29 of 36] Compiling Hercules.Effect.Container ( src/Hercules/Effect/Container.hs, dist/build/Hercules/Effect/Container.o, dist/build/Hercules/Effect/Container.dyn_o )
hercules-ci-agent> src/Hercules/Effect/Container.hs:151:30: warning: [GHC-68441] [-Wdeprecations]
hercules-ci-agent>     In the use of ‘hGetLine’ (imported from Data.ByteString):
hercules-ci-agent>     Deprecated: "Deprecated since @bytestring-0.12@. Use 'Data.ByteString.Char8.hGetLine' instead. (Functions that rely on ASCII encodings belong in "Data.ByteString.Char8")"
hercules-ci-agent>     |
hercules-ci-agent> 151 |                   handleEOF (BS.hGetLine master) >>= \case
hercules-ci-agent>     |                              ^^^^^^^^^^^
hercules-ci-agent> 
hercules-ci-agent> [30 of 36] Compiling Hercules.Secrets ( src/Hercules/Secrets.hs, dist/build/Hercules/Secrets.o, dist/build/Hercules/Secrets.dyn_o )
hercules-ci-agent> [31 of 36] Compiling Hercules.Agent.WorkerProtocol.Command.Effect ( src/Hercules/Agent/WorkerProtocol/Command/Effect.hs, dist/build/Hercules/Agent/WorkerProtocol/Command/Effect.o, dist/build/Hercules/Agent/WorkerProtocol/Command/Effect.dyn_o )
hercules-ci-agent> [32 of 36] Compiling Hercules.Agent.WorkerProtocol.Command ( src/Hercules/Agent/WorkerProtocol/Command.hs, dist/build/Hercules/Agent/WorkerProtocol/Command.o, dist/build/Hercules/Agent/WorkerProtocol/Command.dyn_o )
hercules-ci-agent> [33 of 36] Compiling Hercules.UserException ( src/Hercules/UserException.hs, dist/build/Hercules/UserException.o, dist/build/Hercules/UserException.dyn_o )
hercules-ci-agent> [34 of 36] Compiling Paths_hercules_ci_agent ( dist/build/autogen/Paths_hercules_ci_agent.hs, dist/build/Paths_hercules_ci_agent.o, dist/build/Paths_hercules_ci_agent.dyn_o )
hercules-ci-agent> [35 of 36] Compiling Hercules.Agent.WorkerProcess ( src/Hercules/Agent/WorkerProcess.hs, dist/build/Hercules/Agent/WorkerProcess.o, dist/build/Hercules/Agent/WorkerProcess.dyn_o )
hercules-ci-agent> [36 of 36] Compiling Hercules.Effect  ( src/Hercules/Effect.hs, dist/build/Hercules/Effect.o, dist/build/Hercules/Effect.dyn_o )
error: build of '/nix/store/g9wc3l4h16dqd3pjcp5hss9wyqz06r2c-hercules-ci-agent-0.10.7.drv' on 'ssh-ng://nix@darwin02.nix-community.org' failed: Cannot build '/nix/store/g9wc3l4h16dqd3pjcp5hss9wyqz06r2c-hercules-ci-agent-0.10.7.drv'.

```
