From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonar/radarr: fix darwin sandbox build
Date: Tue, 17 Feb 2026 15:52:10 +0000
Message-ID: <491217.c3915510677@nixpkgs.nixlore.dev>
In-Reply-To: <491217@nixpkgs.nixlore.dev>
References: <491217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491217#issuecomment-3915510677
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have such access (aarch64-darwin only), so if you give me a debugging recipe, I can try it for you later and share the results.

That would be great.  There are probably easier ways to do some of this, but what I'd suggest:

1. start with master, not this PR
2. `nix build -f. sonarr`
3. make sure the sandbox is enabled
4. `nix build -f. sonarr --debug --rebuild 2>&1 | tee log` to get a log containing the sandbox profile
5. clip the sandbox profile out of the log (lines from `sandbox setup: Generated sandbox profile:` to the end of `sandbox setup:`, remove the prefix, save to a file (e.g. `sb-profile`)
6. `nix develop -f. sonarr`
7. `cd $NIX_BUILD_TOP`
8. `phases="${prePhases[*]:-} unpackPhase patchPhase ${preConfigurePhases[*]:-}             configurePhase ${preBuildPhases[*]:-} buildPhase" genericBuild`
9. Run vstest in sandbox (test command found using `(set -x; runPhase checkPhase)`)
```
sandbox-exec -f sb-profile -D _GLOBAL_TMP_DIR="$TMPDIR" -D _NIX_BUILD_TOP="$NIX_BUILD_TOP" -D _ALLOW_LOCAL_NETWORKING=t dotnet test src/NzbDrone.Common.Test/Sonarr.Common.Test.csproj -maxcpucount:2 -p:ContinuousIntegrationBuild=true -p:Deterministic=true --configuration Release --no-restore --no-build --logger 'console;verbosity=normal' --runtime osx-arm64 --property:TargetFramework=net8.0 --property:EnableAnalyzers=false --property:SentryUploadSymbols=false '--property:Copyright=Copyright 2014-2025 sonarr.tv (GNU General Public v3)' --property:AssemblyVersion=4.0.16.2944 --property:AssemblyConfiguration=main --property:RuntimeIdentifier=osx-arm64 '--filter:TestCategory!=ManualTest&TestCategory!=IntegrationTest&TestCategory!=AutomationTest&FullyQualifiedName!=NzbDrone.Mono.Test.DiskProviderTests.DiskProviderFixture.should_preserve_setgid_on_set_folder_permissions&FullyQualifiedName!=NzbDrone.Mono.Test.DiskProviderTests.DiskProviderFixture.should_clear_setgid_on_set_folder_permissions&FullyQualifiedName!=NzbDrone.Mono.Test.DiskProviderTests.FreeSpaceFixture.should_return_free_disk_space&FullyQualifiedName!=NzbDrone.Mono.Test.EnvironmentInfo.ReleaseFileVersionAdapterFixture.should_get_version_info&FullyQualifiedName!=NzbDrone.Common.Test.ProcessProviderFixture.Should_be_able_to_start_process&FullyQualifiedName!=NzbDrone.Common.Test.ProcessProviderFixture.kill_all_should_kill_all_process_with_name&FullyQualifiedName!~NzbDrone.Core.Test.TvTests.RefreshEpisodeServiceFixture&FullyQualifiedName!~NzbDrone.Core.Test.UpdateTests.UpdatePackageProviderFixture&FullyQualifiedName!~NzbDrone.Core.Test.Http.HttpProxySettingsProviderFixture&FullyQualifiedName!=NzbDrone.Common.Test.ServiceFactoryFixture.event_handlers_should_be_unique'
```
(this should fail with the same error as the sandbox build)

Now you're in a position to reproduce it easily and modify the sandbox profile.

Apparently you can use `log stream --style compact --predicate 'sender=="Sandbox"'` to log sandbox violations.  You'll presumably need to remove `(with no-log)` from the profile, and there may be other options related to logging.  I found this on (https://igorstechnoclub.com/sandbox-exec/)

Another option might be to use `tcpdump` to see what it's doing.

I also found this issue with some relevant discussion: https://github.com/NixOS/nix/pull/11270

I've found that adding `(allow network-outbound (local ip "localhost:*"))` is sufficient to fix the problem, but I think that's still going to give full network access.  Any restriction on `remote ip` seems to break it.
