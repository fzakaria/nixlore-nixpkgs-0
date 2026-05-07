From: "lunrox-luna" <lunrox-luna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: musikcube: Cannot play any music due to SIGKILL (Code Signature Invalid)
Date: Thu, 07 May 2026 02:23:22 +0000
Message-ID: <517508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517508
X-GitHub-Login: lunrox-luna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Musikcube opens correctly, but upon playing any file, it quits with `zsh: killed`.

In `~/Library/Logs/DiagnosticReports` a file is created which seems to detail the error. The file is huge so I have hopefully copied the right part. I have added this to the relevant logs section.

Sorry about the formatting, it just is like that unfortunately.

### Steps to reproduce

1. install musikcube on darwin (unstable nixpkgs)
2. run musikcube and add a folder with music
3. attempt to play a song

### Expected behaviour

The song should play.

### Screenshots

_No response_

### Relevant log output

```console
{
  "uptime" : 440000,
  "procRole" : "Unspecified",
  "version" : 2,
  "userID" : 501,
  "deployVersion" : 210,
  "modelCode" : "Mac16,10",
  "coalitionID" : 74613,
  "osVersion" : {
    "train" : "macOS 15.7.5",
    "build" : "24G623",
    "releaseType" : "User"
  },
  "captureTime" : "2026-05-07 03:08:41.9585 +0100",
  "codeSigningMonitor" : 2,
  "incident" : "E06BE56B-48A1-46D6-8E28-6D516EF2F2E8",
  "pid" : 62648,
  "translated" : false,
  "cpuType" : "ARM-64",
  "roots_installed" : 0,
  "bug_type" : "309",
  "procLaunch" : "2026-05-07 03:08:33.7708 +0100",
  "procStartAbsTime" : 10766705710855,
  "procExitAbsTime" : 10766902168101,
  "procName" : "musikcube",
  "procPath" : "\/Volumes\/VOLUME\/*\/musikcube",
  "parentProc" : "zsh",
  "parentPid" : 62577,
  "coalitionName" : "net.kovidgoyal.kitty",
  "crashReporterKey" : "23843381-18FD-976B-DB71-14254DB884B4",
  "appleIntelligenceStatus" : {"state":"unavailable","reasons":["selectedLanguageDoesNotMatchSelectedSiriLanguage"]},
  "responsiblePid" : 62574,
  "responsibleProc" : ".kitty-wrapped",
  "codeSigningID" : "musikcube",
  "codeSigningTeamID" : "",
  "codeSigningFlags" : 587334144,
  "codeSigningValidationCategory" : 0,
  "codeSigningTrustLevel" : 4294967295,
  "codeSigningAuxiliaryInfo" : 0,
  "instructionByteStream" : {"beforePC":"aZlC+TtBQLlpNkD5KiFBOV8JAHJhAABUSgkAMiohATnpV0D56f8JqQ==","atPC":"9AJAObTGADQYAIBS638IqRYAgFJ\/BQCxGgGLmugDDZEIBQCR6CcA+Q=="},
  "bootSessionUUID" : "579ABBE8-E651-4E70-955F-0C535E77A977",
  "sip" : "enabled",
  "vmRegionInfo" : "0x104b496e1 is in 0x10494c000-0x104b84000;  bytes after start: 2086625  bytes before end: 239902\n      REGION TYPE                    START - END         [ VSIZE] PRT\/MAX SHRMOD  REGION DETAIL\n      mapped file                 104930000-104944000    [   80K] r--\/r-- SM=COW  Object_id=49eedfd8\n      GAP OF 0x8000 BYTES\n--->  __TEXT                      10494c000-104b84000    [ 2272K] r-x\/rwx SM=COW  \/Volumes\/VOLUME\/*\/libavformat.62.3.100.dylib\n      __DATA_CONST                104b84000-104bbc000    [  224K] r--\/rwx SM=COW  \/Volumes\/VOLUME\/*\/libavformat.62.3.100.dylib",
  "exception" : {"codes":"0x0000000000000032, 0x0000000104b496e1","rawCodes":[50,4373911265],"type":"EXC_BAD_ACCESS","signal":"SIGKILL (Code Signature Invalid)","subtype":"UNKNOWN_0x32 at 0x0000000104b496e1"},
  "termination" : {"flags":0,"code":2,"namespace":"CODESIGNING","indicator":"Invalid Page"},
  "vmregioninfo" : "0x104b496e1 is in 0x10494c000-0x104b84000;  bytes after start: 2086625  bytes before end: 239902\n      REGION TYPE                    START - END         [ VSIZE] PRT\/MAX SHRMOD  REGION DETAIL\n      mapped file                 104930000-104944000    [   80K] r--\/r-- SM=COW  Object_id=49eedfd8\n      GAP OF 0x8000 BYTES\n--->  __TEXT                      10494c000-104b84000    [ 2272K] r-x\/rwx SM=COW  \/Volumes\/VOLUME\/*\/libavformat.62.3.100.dylib\n      __DATA_CONST                104b84000-104bbc000    [  224K] r--\/rwx SM=COW  \/Volumes\/VOLUME\/*\/libavformat.62.3.100.dylib",
  "extMods" : {"caller":{"thread_create":0,"thread_set_state":0,"task_for_pid":0},"system":{"thread_create":0,"thread_set_state":0,"task_for_pid":0},"targeted":{"thread_create":0,"thread_set_state":0,"task_for_pid":0},"warnings":0},
  "faultingThread" : 14,
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.6+1`
 - nixpkgs: `/nix/store/sniaw7fg1qz1ky7k9p44lnxfbjsbg33n-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@aanderse @afh 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517508
