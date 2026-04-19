From: "m1-s" <m1-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: add option to filter log output for specific systemd units
Date: Sun, 19 Apr 2026 00:07:04 +0000
Message-ID: <509655.c4274818989@nixpkgs.nixlore.dev>
In-Reply-To: <509655@nixpkgs.nixlore.dev>
References: <509655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509655#issuecomment-4274818989
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>To reflect the discussion we've had at oceansprint

Yes, I looked into that approach. Sorry that I did not come back to you about it. 

I think exposing the systemd events of the VM to the test driver makes a lot of sense and opens up a lot of new exciting possibilities for the test driver. Customizing logging is only one. We are talking about two different use cases here:

- ignoring logs before a specified systemd target (event based filtering)
- filtering the logs for specified systemd units (content based filtering)

Both are valid use cases that the test driver could support. This PR is about the latter use case. As far as I understand, the systemd VM interface does not relate to this.

Prefix: Often, a nixos test is used to test a nixos module. That module can be considered the "module under test". Often, the module will start systemd services. These services can be considered "services under test".

> It's far too easy to miss units that are relevant here. 

Usually, the user will know what units are running in the test and which of them are relevant since they have defined the test.

I assume you are referencing a scenario where the user set up the filtering on the "services under test", but due to some other unexpected condition the test fails, e.g. missing free disk space. In this case the error message may get eaten by the log filtering without the user being aware of it. To handle this case more graciously, we could do the following things on a failing test:

1. At the end of the test, print a warning that reminds the user that they have log filtering activated and that the log output that they see is incomplete.
2. Print the last x lines of the unfiltered log output.
3. Ensure we write the unfiltered log output to the build directory (alongside the filtered one) so that it can be inspected when running the test with `--keep-failed`.

> for postgresql we have a postgresql.target pulling in multiple services that you'd all have to list by hand 

This is an optional feature. You do not have to list anything. This PR is all about empowering the users of the test driver by simplifying the access to the logs that they care about.

The user may be the author of the "module under test". If this is the case, they will know all implementation details about the available units anyway. If they are not the author of the module and they want to write code that depends on implementation details inside the module, then we can not protect them from that. Referencing internal systemd units from a test is already possible via `wait_for_unit`, `get_unit_info` etc. How does this PR make that situation worse? 

> and I don't think adding new services as a subsystem maintainer should become a hassle for users.

I agree. Can you help me understand how this relates to this PR?

> it's really easy to have overly strict filters making debugging really annoying

Let the user be the judge of that. If they consider the filtering too strict, they can make it less strict or disable filtering altogether.

> So the current approach is something I'd expect to be more of a hassle than something useful.

I expect it to be very useful. This PR allows you to filter your log output so you only get the output from the "services under test". You get exactly the information that you care about in a test.
