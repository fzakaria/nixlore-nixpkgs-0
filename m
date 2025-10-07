From: "rokk4" <rokk4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_zammad_6.5.1_=E2=86=92_6.5.2?=
Date: Tue, 07 Oct 2025 14:49:14 +0000
Message-ID: <449531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449531
X-GitHub-Login: rokk4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Package name

zammad

### Upstream version

6.5.2

### Nixpkgs version

6.5.1

### Changelog

https://zammad.com/en/releases/6-5-2

### Additional context

# Summary of Zammad 6.5.2 **Security Release** Notes

An **immediate update** to **Zammad 6.5.2** is strongly recommended for self-hosted instances to address three significant security vulnerabilities. SaaS instances have already been patched.

---

### 1. Sensitive Data Entry in Log Files
*   **Vulnerability:** The Zammad admin interface was writing sensitive information, such as private keys, certificates, and passphrases, into the Rails log file.
*   **Required Action (Self-Hosted):**
    *   Update to version 6.5.2 immediately.
    *   Review existing log files and any connected systems that process these logs.
    *   Cleanse and remove any sensitive data that may have been exposed.
*   **Security Advisory:** `ZAA-2025-07`

### 2. Incorrect Access Control
*   **Vulnerability:** The access control for the HTTP logging subsystem (HttpLog) API was too broad. Any permission under `admin.*` was sufficient to access all log data.
*   **Resolution:** Access is now more granular, restricting users to only the relevant parts of the logs (e.g., `admin.webhook`).
*   **Required Action (Self-Hosted):**
    *   Update to the latest version to apply the refined access controls.
*   **Security Advisory:** `ZAA-2025-08`

### 3. Insecure Storage of Sensitive Information
*   **Vulnerability:** The HttpLog subsystem was storing complete requests in the database, which included sensitive content like tokens, secrets, or other credentials.
*   **Resolution:** This logging behavior has been stopped. The update also cleanses existing HttpLog database records to remove this sensitive information.
*   **Required Action (Self-Hosted):**
    *   Perform the update to implement the correction and data cleanup.
*   **Security Advisory:** `ZAA-2025-09`

### Notify maintainers

@Radvendii @NetaliDev 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/449531
