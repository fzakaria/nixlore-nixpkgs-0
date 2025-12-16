From: "NoRePercussions" <NoRePercussions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.celery
Date: Tue, 16 Dec 2025 17:59:17 +0000
Message-ID: <471417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471417
X-GitHub-Login: NoRePercussions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Steps to reproduce

`nix build nixpkgs/c8cfcd6#python313Packages.celery --rebuild`
`nix build nixpkgs/c6f52eb#python313Packages.celery --rebuild`

(two latest 25.11 tags at time of PR creation)

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/314894982

### Relevant log output
```console
=================================== FAILURES ===================================
____________ test_MongoBackend.test_regression_worker_startup_info _____________
[gw0] linux -- Python 3.13.9 /nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/bin/python3.13

accept_content = ('json', 'pickle')

    def check_privileges(accept_content):
        if grp is None or pwd is None:
            return
        pickle_or_serialize = ('pickle' in accept_content
                               or 'application/group-python-serialize' in accept_content)
    
        uid = os.getuid() if hasattr(os, 'getuid') else 65535
        gid = os.getgid() if hasattr(os, 'getgid') else 65535
        euid = os.geteuid() if hasattr(os, 'geteuid') else 65535
        egid = os.getegid() if hasattr(os, 'getegid') else 65535
    
        if hasattr(os, 'fchown'):
            if not all(hasattr(os, attr)
                       for attr in ('getuid', 'getgid', 'geteuid', 'getegid')):
                raise SecurityError('suspicious platform, contact support')
    
        # Get the group database entry for the current user's group and effective
        # group id using grp.getgrgid() method
        # We must handle the case where either the gid or the egid are not found.
        try:
>           gid_entry = grp.getgrgid(gid)
                        ^^^^^^^^^^^^^^^^^
E           KeyError: 'getgrgid(): gid not found: 30000'

celery/platforms.py:808: KeyError

During handling of the above exception, another exception occurred:

self = <t.unit.backends.test_mongodb.test_MongoBackend object at 0xffffeba36cb0>

    def test_regression_worker_startup_info(self):
        self.app.conf.result_backend = (
            'mongodb://user:password@host0.com:43437,host1.com:43437'
            '/work4us?replicaSet=rs&ssl=true'
        )
>       worker = self.app.Worker()
                 ^^^^^^^^^^^^^^^^^

t/unit/backends/test_mongodb.py:607: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
celery/worker/worker.py:95: in __init__
    self.on_before_init(**kwargs)
celery/apps/worker.py:98: in on_before_init
    check_privileges(self.app.conf.accept_content)
celery/platforms.py:812: in check_privileges
    _warn_or_raise_security_error(egid, euid, gid, uid,
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

egid = 30000, euid = 30001, gid = 30000, uid = 30001, pickle_or_serialize = True

    def _warn_or_raise_security_error(egid, euid, gid, uid, pickle_or_serialize):
        c_force_root = os.environ.get('C_FORCE_ROOT', False)
    
        if pickle_or_serialize and not c_force_root:
>           raise SecurityError(ROOT_DISALLOWED.format(
                uid=uid, euid=euid, gid=gid, egid=egid,
            ))
E           celery.exceptions.SecurityError: Running a worker with superuser privileges when the
E           worker accepts messages serialized with pickle is a very bad idea!
E           
E           If you really want to continue then you have to set the C_FORCE_ROOT
E           environment variable (but please think about this before you do).
E           
E           User information: uid=30001 euid=30001 gid=30000 egid=30000

celery/platforms.py:837: SecurityError
____________________ test_check_privileges[accept_content0] ____________________
[gw0] linux -- Python 3.13.9 /nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/bin/python3.13

accept_content = {'pickle'}

    def check_privileges(accept_content):
        if grp is None or pwd is None:
            return
        pickle_or_serialize = ('pickle' in accept_content
                               or 'application/group-python-serialize' in accept_content)
    
        uid = os.getuid() if hasattr(os, 'getuid') else 65535
        gid = os.getgid() if hasattr(os, 'getgid') else 65535
        euid = os.geteuid() if hasattr(os, 'geteuid') else 65535
        egid = os.getegid() if hasattr(os, 'getegid') else 65535
    
        if hasattr(os, 'fchown'):
            if not all(hasattr(os, attr)
                       for attr in ('getuid', 'getgid', 'geteuid', 'getegid')):
                raise SecurityError('suspicious platform, contact support')
    
        # Get the group database entry for the current user's group and effective
        # group id using grp.getgrgid() method
        # We must handle the case where either the gid or the egid are not found.
        try:
>           gid_entry = grp.getgrgid(gid)
                        ^^^^^^^^^^^^^^^^^
E           KeyError: 'getgrgid(): gid not found: 30000'

celery/platforms.py:808: KeyError

During handling of the above exception, another exception occurred:

accept_content = {'pickle'}, recwarn = WarningsRecorder(record=True)

    @pytest.mark.parametrize('accept_content', [
        {'pickle'},
        {'application/group-python-serialize'},
        {'pickle', 'application/group-python-serialize'}
    ])
    def test_check_privileges(accept_content, recwarn):
>       check_privileges(accept_content)

t/unit/utils/test_platforms.py:875: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
celery/platforms.py:812: in check_privileges
    _warn_or_raise_security_error(egid, euid, gid, uid,
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

egid = 30000, euid = 30001, gid = 30000, uid = 30001, pickle_or_serialize = True

    def _warn_or_raise_security_error(egid, euid, gid, uid, pickle_or_serialize):
        c_force_root = os.environ.get('C_FORCE_ROOT', False)
    
        if pickle_or_serialize and not c_force_root:
>           raise SecurityError(ROOT_DISALLOWED.format(
                uid=uid, euid=euid, gid=gid, egid=egid,
            ))
E           celery.exceptions.SecurityError: Running a worker with superuser privileges when the
E           worker accepts messages serialized with pickle is a very bad idea!
E           
E           If you really want to continue then you have to set the C_FORCE_ROOT
E           environment variable (but please think about this before you do).
E           
E           User information: uid=30001 euid=30001 gid=30000 egid=30000

celery/platforms.py:837: SecurityError
____________________ test_check_privileges[accept_content1] ____________________
[gw0] linux -- Python 3.13.9 /nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/bin/python3.13

accept_content = {'application/group-python-serialize'}

    def check_privileges(accept_content):
        if grp is None or pwd is None:
            return
        pickle_or_serialize = ('pickle' in accept_content
                               or 'application/group-python-serialize' in accept_content)
    
        uid = os.getuid() if hasattr(os, 'getuid') else 65535
        gid = os.getgid() if hasattr(os, 'getgid') else 65535
        euid = os.geteuid() if hasattr(os, 'geteuid') else 65535
        egid = os.getegid() if hasattr(os, 'getegid') else 65535
    
        if hasattr(os, 'fchown'):
            if not all(hasattr(os, attr)
                       for attr in ('getuid', 'getgid', 'geteuid', 'getegid')):
                raise SecurityError('suspicious platform, contact support')
    
        # Get the group database entry for the current user's group and effective
        # group id using grp.getgrgid() method
        # We must handle the case where either the gid or the egid are not found.
        try:
>           gid_entry = grp.getgrgid(gid)
                        ^^^^^^^^^^^^^^^^^
E           KeyError: 'getgrgid(): gid not found: 30000'

celery/platforms.py:808: KeyError

During handling of the above exception, another exception occurred:

accept_content = {'application/group-python-serialize'}
recwarn = WarningsRecorder(record=True)

    @pytest.mark.parametrize('accept_content', [
        {'pickle'},
        {'application/group-python-serialize'},
        {'pickle', 'application/group-python-serialize'}
    ])
    def test_check_privileges(accept_content, recwarn):
>       check_privileges(accept_content)

t/unit/utils/test_platforms.py:875: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
celery/platforms.py:812: in check_privileges
    _warn_or_raise_security_error(egid, euid, gid, uid,
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

egid = 30000, euid = 30001, gid = 30000, uid = 30001, pickle_or_serialize = True

    def _warn_or_raise_security_error(egid, euid, gid, uid, pickle_or_serialize):
        c_force_root = os.environ.get('C_FORCE_ROOT', False)
    
        if pickle_or_serialize and not c_force_root:
>           raise SecurityError(ROOT_DISALLOWED.format(
                uid=uid, euid=euid, gid=gid, egid=egid,
            ))
E           celery.exceptions.SecurityError: Running a worker with superuser privileges when the
E           worker accepts messages serialized with pickle is a very bad idea!
E           
E           If you really want to continue then you have to set the C_FORCE_ROOT
E           environment variable (but please think about this before you do).
E           
E           User information: uid=30001 euid=30001 gid=30000 egid=30000

celery/platforms.py:837: SecurityError
____________________ test_check_privileges[accept_content2] ____________________
[gw0] linux -- Python 3.13.9 /nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/bin/python3.13

accept_content = {'application/group-python-serialize', 'pickle'}

    def check_privileges(accept_content):
        if grp is None or pwd is None:
            return
        pickle_or_serialize = ('pickle' in accept_content
                               or 'application/group-python-serialize' in accept_content)
    
        uid = os.getuid() if hasattr(os, 'getuid') else 65535
        gid = os.getgid() if hasattr(os, 'getgid') else 65535
        euid = os.geteuid() if hasattr(os, 'geteuid') else 65535
        egid = os.getegid() if hasattr(os, 'getegid') else 65535
    
        if hasattr(os, 'fchown'):
            if not all(hasattr(os, attr)
                       for attr in ('getuid', 'getgid', 'geteuid', 'getegid')):
                raise SecurityError('suspicious platform, contact support')
    
        # Get the group database entry for the current user's group and effective
        # group id using grp.getgrgid() method
        # We must handle the case where either the gid or the egid are not found.
        try:
>           gid_entry = grp.getgrgid(gid)
                        ^^^^^^^^^^^^^^^^^
E           KeyError: 'getgrgid(): gid not found: 30000'

celery/platforms.py:808: KeyError

During handling of the above exception, another exception occurred:

accept_content = {'application/group-python-serialize', 'pickle'}
recwarn = WarningsRecorder(record=True)

    @pytest.mark.parametrize('accept_content', [
        {'pickle'},
        {'application/group-python-serialize'},
        {'pickle', 'application/group-python-serialize'}
    ])
    def test_check_privileges(accept_content, recwarn):
>       check_privileges(accept_content)

t/unit/utils/test_platforms.py:875: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
celery/platforms.py:812: in check_privileges
    _warn_or_raise_security_error(egid, euid, gid, uid,
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

egid = 30000, euid = 30001, gid = 30000, uid = 30001, pickle_or_serialize = True

    def _warn_or_raise_security_error(egid, euid, gid, uid, pickle_or_serialize):
        c_force_root = os.environ.get('C_FORCE_ROOT', False)
    
        if pickle_or_serialize and not c_force_root:
>           raise SecurityError(ROOT_DISALLOWED.format(
                uid=uid, euid=euid, gid=gid, egid=egid,
            ))
E           celery.exceptions.SecurityError: Running a worker with superuser privileges when the
E           worker accepts messages serialized with pickle is a very bad idea!
E           
E           If you really want to continue then you have to set the C_FORCE_ROOT
E           environment variable (but please think about this before you do).
E           
E           User information: uid=30001 euid=30001 gid=30000 egid=30000

celery/platforms.py:837: SecurityError
```
### Additional context

I've only tested on aarch64-linux so far.

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.34-hardened1, NixOS, 25.11 (Xantusia), 25.11.20250627.30e2e28`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/igmrb3hj6wr27ll3nlgjfaawf5jsjvji-source`

### Notify maintainers

@fabaff

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/471417
