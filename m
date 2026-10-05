From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: paperless-ngx: tests fail depending on timezone
Date: Mon, 05 Oct 2026 01:32:45 +0000
Message-ID: <570344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570344
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

My local timezone is `America/Los_Angeles` and (I assume) when the time is after UTC midnight, the test `src/documents/tests/test_consumer.py::TestConsumer::testNormalOperation` fails with `AssertionError: 5 != 4`.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
_______________________ TestConsumer.testNormalOperation _______________________
[gw10] linux -- Python 3.14.7 /nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3.14

self = <documents.tests.test_consumer.TestConsumer testMethod=testNormalOperation>

    @override_settings(
        FILENAME_FORMAT=None,
        TIME_ZONE="America/Chicago",
        ARCHIVE_FILE_GENERATION="always",
    )
    def testNormalOperation(self) -> None:
        filename = self.get_test_file()
    
        # Get the local time, as an aware datetime
        # Roughly equal to file modification time
        rough_create_date_local = timezone.localtime(timezone.now())
    
        with self.get_consumer(filename) as consumer:
            consumer.run()
    
            document = Document.objects.first()
            assert document is not None
    
        self.assertIsNotNone(document)
    
        self.assertEqual(document.content, "The Text")
        self.assertEqual(
            document.title,
            Path(filename).stem,
        )
        self.assertIsNone(document.correspondent)
        self.assertIsNone(document.document_type)
        self.assertEqual(document.filename, "0000001.pdf")
        self.assertEqual(document.archive_filename, "0000001.pdf")
    
        self.assertIsFile(document.source_path)
    
        self.assertIsFile(document.thumbnail_path)
    
        self.assertIsFile(document.archive_path)
    
        self.assertEqual(
            document.checksum,
            "1093cf6e32adbd16b06969df09215d42c4a3a8938cc18b39455953f08d1ff2ab",
        )
        self.assertEqual(
            document.archive_checksum,
            "706124ecde3c31616992fa979caed17a726b1c9ccdba70e82a4ff796cea97ccf",
        )
    
        self.assertIsNotFile(filename)
    
        self._assert_first_last_send_progress()
    
        self.assertEqual(document.created.year, rough_create_date_local.year)
        self.assertEqual(document.created.month, rough_create_date_local.month)
>       self.assertEqual(document.created.day, rough_create_date_local.day)
E       AssertionError: 5 != 4

src/documents/tests/test_consumer.py:284: AssertionError
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.53, NixOS, 26.11 (Zokor), 26.11.20261004.2f45e44`
 - multi-user?: `yes`
 - sandbox: `yes`

### Notify maintainers

@leona-ya @SuperSandro2000 @erikarvstedt

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/570344
