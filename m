From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix builds cannot be done as an unpriviliged user within NixOS tests
Date: Tue, 31 Mar 2026 16:14:41 +0000
Message-ID: <505137.c4163802309@nixpkgs.nixlore.dev>
In-Reply-To: <505137@nixpkgs.nixlore.dev>
References: <505137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505137#issuecomment-4163802309
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @winterqt i am not sure if i am completely off now, but it looks like the problem is we are creating the `result` symlink in a folder without write permissions.

When i run the test like this:

```python
        machine.wait_for_unit("multi-user.target")
        machine.copy_from_host("${src}", "/home/alice/foo")
        print(machine.succeed("chown -R alice /home/alice/foo && ls -lahR /home/alice"))
        machine.succeed("runuser - alice -c 'touch /home/alice/foo/lol'")
```

i get a similar error:

```console
machine: must succeed: chown -R alice /home/alice/foo && ls -lahR /home/alice
...
/home/alice:
total 12K
drwx------ 3 alice users 4.0K Mar 31 16:09 .
drwxr-xr-x 3 root  root  4.0K Mar 31 16:09 ..
dr-xr-xr-x 2 alice root  4.0K Mar 31 16:09 foo

/home/alice/foo:
total 12K
dr-xr-xr-x 2 alice root  4.0K Mar 31 16:09 .
drwx------ 3 alice users 4.0K Mar 31 16:09 ..
-r--r--r-- 1 alice root   126 Mar 31 16:09 meow.nix

machine: must succeed: runuser - alice -c 'touch /home/alice/foo/lol'
...
machine # touch: cannot touch '/home/alice/foo/lol': Permission denied
```

Looking at the perms in the `foo` folder it is not surprising that we can't create a file there regardless of the owner, or am i missing something?

we don't need a integration test for this:

```console
$ mkdir test
$ chmod 555 test
$ touch test/lol
touch: cannot touch 'test/lol': Permission denied
$ ll test
total 8
4 dr-xr-xr-x  2 tfc users 4096 Mar 31 16:12 .
4 drwxr-xr-x 13 tfc users 4096 Mar 31 16:12 ..
```

please bear with me if i got something *completely* wrong.
