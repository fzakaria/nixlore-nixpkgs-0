From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support of Cyber Resilience Act
Date: Sun, 21 Dec 2025 16:59:44 +0000
Message-ID: <472828.c3679093227@nixpkgs.nixlore.dev>
In-Reply-To: <472828@nixpkgs.nixlore.dev>
References: <472828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472828#issuecomment-3679093227
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, for the benefits of those that wouldn't know, *BSI-TR-03183-2* is not law, and is not the CRA. They are guidelines and recommendations about means to achieve compliance.

That doesn't mean it's worthless, mind you. Only that these are not *requirements*.

* * *

> The requirement is to reliably match vulnerabilities, the way does not matter. If you can not match vulnerabilities because of inadequate data, manual match / adjustment need, .. the CRA is not fulfilled?

Good thing that CPE data is sufficient and correct. Which it is not. The CRA is not fulfilled by the broader ecosystem *already*, following your definition.

We have additional tracking for a couple of sensitive projects, and many of the security fixes that do have CVEs are not getting matched because the CVE data does not include the necessary data to match. Conversely, we have a lot of CVEs that match as false positives because the data is incomplete or plain wrong.

Mind you, not data within Nixpkgs. This is about data from an SBOM that is “known good”, and follows the industry standards.

* * *

And, instead of vaguely being angry at the state of the broader ecosystem, I'll instead add details relevant to *BSI-TR-03183-2*.

> **5.2.4 Additional data fields for each component**
>
> For each component included in an SBOM, the following information MUST additionally be provided, if it exists and fulfils the requirements of an SBOM format specification for the specific data field:
>
> [...]
> Other unique identifiers: Other identifiers that can be used to identify the component or to look it up in relevant databases, such as Common Platform Enumeration (CPE) or Package URL (purl).

The SBOM does not need to contain CPEs or PURLs for all entries. In fact, the requirements here are IMO clear enough: they should only include the data when available (and correct).

The requirement also is not limited to CPEs and PURLs. For example, other identifiers fulfilling those requirements can be sufficient.

I'm pointing this out here because this has clear implications: there shouldn't be any "fancy" attempt at guesstimating any CPEs or PURLs. **Only *intentful* additions of CPE information and PURLs.**

And mind you all, that matters for following *BSI-TR-03183-2*, which are guidelines for achieving CRA compliance.
