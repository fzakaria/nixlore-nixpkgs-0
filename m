From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mender-artifact: init at 4.2.0
Date: Wed, 11 Feb 2026 23:58:22 +0000
Message-ID: <482741.c3887879924@nixpkgs.nixlore.dev>
In-Reply-To: <482741@nixpkgs.nixlore.dev>
References: <482741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482741#issuecomment-3887879924
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addressed comment about finalAttrs.

I don't have the bandwidth currently to put myself down as a maintainer.

I tested this in an overlay to sign and verify mender artifacts.

There are integration tests that are failing during the build that I assume is due to nix build isolation.
```
--- FAIL: TestCopyRootfsImage (2.94s)
    --- FAIL: TestCopyRootfsImage/write_artifact_info_file_to_stdout (0.02s)
        --- FAIL: TestCopyRootfsImage/write_artifact_info_file_to_stdout/artifact.mender (0.01s)
            copy_test.go:842:
            copy_test.go:843: Test argument vector: {/build/mender-modify599242678/artifact.mender [mender-artifact cat /build/mender-modify599242678/artifact.mender:/etc/mender/artifact_info]}
            copy_test.go:844: cmd: write artifact_info file to stdout failed with err: failed to open the partition reader: err: fsck command not found: exec: "/usr/local/sbin/fsck.ext4": stat /usr/local/sbin/fsc>
        --- FAIL: TestCopyRootfsImage/write_artifact_info_file_to_stdout/mender_test.sdimg (0.00s)
            copy_test.go:842:
            copy_test.go:843: Test argument vector: {/build/mender-modify599242678/mender_test.sdimg [mender-artifact cat /build/mender-modify599242678/mender_test.sdimg:/etc/mender/artifact_info]}
            copy_test.go:844: cmd: write artifact_info file to stdout failed with err: failed to open the partition reader: err: `parted` binary not found on the system: exec: "/usr/local/sbin/parted": stat /usr/>
        --- FAIL: TestCopyRootfsImage/write_artifact_info_file_to_stdout/mender_test_fat.sdimg (0.00s)

```
