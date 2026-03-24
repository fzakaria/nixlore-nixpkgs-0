From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Tue, 24 Mar 2026 19:08:12 +0000
Message-ID: <494583.c4120719171@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-4120719171
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so after updating my machines once more I'm now[^now] running into the following:

[^now]: "now" being after I rolled out the version with the *PATH* wrapper. Before that *ceph-mgr* tried calling *ceph* but since it wasn't on the *PATH* it just failed. Only now can it actually call the binary and fail in other, more Interesting™ ways.

```text
HEALTH_ERR Module 'prometheus' has failed: not all arguments converted during string formatting
[ERR] MGR_MODULE_ERROR: Module 'prometheus' has failed: not all arguments converted during string formatting
    Module 'prometheus' has failed: not all arguments converted during string formatting
```

This happens because [JSON deserialisation fails](https://github.com/ceph/ceph/blob/f665b963355ce1690cbd6dd6551e1f10ea0b5e15/src/pybind/mgr/prometheus/module.py#L2060) on an empty string which is returned because the command invoked actually err's out printing this:

```text
No orchestrator configured (try `ceph orch set backend`)
```

Despite a big [return code overhaul](https://github.com/ceph/ceph/blob/f665b963355ce1690cbd6dd6551e1f10ea0b5e15/src/pybind/mgr/prometheus/module.py#L2058) in https://github.com/ceph/ceph/pull/64723, the return code of this command is still zero[^rc-guess].
It looks like the prometheus parts are fixed in https://github.com/ceph/ceph/pull/65906 however, since applying that actually fixes the issue for me.

[^rc-guess]: From what I can tell there seems to be an issue of the command being run actually talking to the mgr via the msgr protocol, and the message processing doesn't - on first glance - have a mechanism for return codes.

Question: should I add the patch to the PR? The backport linked above is already merged but, as usual, not part of a release yet.[^rc-merged] I'd think so. Just leave an upvote on this comment and I'll push it later today.

[^rc-merged]: The return code one is part of 20.2.0, however as explained that one doesn't change the return code it appears, so the other fix is needed which isn't part of a release yet.
