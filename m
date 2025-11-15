From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openscap: discover built-in plugins (like SCE)
Date: Sat, 15 Nov 2025 12:32:09 +0000
Message-ID: <461893.c3536447482@nixpkgs.nixlore.dev>
In-Reply-To: <461893@nixpkgs.nixlore.dev>
References: <461893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461893#issuecomment-3536447482
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some debugging:

for
```
<?xml version="1.0" encoding="UTF-8"?>
<Benchmark xmlns="http://checklists.nist.gov/xccdf/1.1" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" id="RHEL-6" xsi:schemaLocation="http://checklists.nist.gov/xccdf/1.1 xccdf-1.1.4.xsd" resolved="0" xml:lang="en-US">
  <status date="2011-12-08">draft</status>
  <title xml:lang="en-US">Sample XCCDF using SCE test engine</title>
  <description xml:lang="en-US">abcd</description>
  <version>0.1</version>
  <model system="urn:xccdf:scoring:default"/>
  <model system="urn:xccdf:scoring:flat"/>
  <Profile id="default">
    <title xml:lang="en-US">Profile For Default Installation</title>
    <description xml:lang="en-US">abcd</description>
    <select idref="rule-1000" selected="true"/>
  </Profile>
  <Group id="bash-passer" hidden="false">
    <title xml:lang="en-US">Check in bash that always passes</title>
    <description xml:lang="en-US">abcd</description>
    <Rule id="rule-1000" selected="true" weight="10.000000">
      <title xml:lang="en-US">Always passes (bash)</title>
      <check system="http://open-scap.org/page/SCE">
        <check-content-ref href="bash-passer.sh"/>
      </check>
    </Rule>
  </Group>

```
```
#!/usr/bin/env bash

# We do this dummy check to ensure $PATH is passed properly
#echo "abcde" | awk '/.+/ {print $1}' | grep "abcde"
which which
RET=$?

if [[ $RET != 0 ]] ; then
    exit $XCCDF_RESULT_FAIL
else
    exit $XCCDF_RESULT_PASS
fi
```
We get the following trace:
```
[pid 28005] execve("/bin/bash", ["bash", "./bash-passer.sh", "./bash-passer.sh"], 0x7ffd72799050 /* 10 vars */) = -1 ENOENT (No such file or directory)
[pid 28005] execve("/sbin/bash", ["bash", "./bash-passer.sh", "./bash-passer.sh"], 0x7ffd72799050 /* 10 vars */) = -1 ENOENT (No such file or directory)
[pid 28005] execve("/usr/bin/bash", ["bash", "./bash-passer.sh", "./bash-passer.sh"], 0x7ffd72799050 /* 10 vars */) = -1 ENOENT (No such file or directory)
[pid 28005] execve("/usr/local/bin/bash", ["bash", "./bash-passer.sh", "./bash-passer.sh"], 0x7ffd72799050 /* 10 vars */) = -1 ENOENT (No such file or directory)
[pid 28005] execve("/usr/sbin/bash", ["bash", "./bash-passer.sh", "./bash-passer.sh"], 0x7ffd72799050 /* 10 vars */) = -1 ENOENT (No such file or directory)
[pid 28005] fcntl(1, F_GETFL)           = 0x1 (flags O_WRONLY)
[pid 28005] write(2, "env: ", 5)        = 5
[pid 28005] write(2, "'bash'", 6)       = 6
[pid 28005] write(2, ": No such file or directory", 27) = 27
[pid 28005] write(2, "\n", 1)           = 1
[pid 28005] close(1)                    = 0
[pid 28005] close(2)                    = 0
[pid 28005] exit_group(127)             = ?
```
which seems to suggest `SCE` is trying to be smart. Which doesn't work. It should just execute the file itself; not try play the role of `env` ?
