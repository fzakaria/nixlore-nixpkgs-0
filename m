From: "mbrgm" <mbrgm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Develop a universal web service definition
Date: Mon, 23 Jan 2017 18:47:02 +0000
Message-ID: <22067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22067
X-GitHub-Login: mbrgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS needs a universal, webserver-agnostic webservice definition. Currently, most webservices are implemented as subservices for Apache httpd, but users should be free to choose the webserver they want to use. The wish for this definition was already mentioned in several issues, but afaik (please correct me if I'm wrong) not worked on in a coordinated way. To start, let's try to compile a list of actionable steps. Please feel free to contribute to this issue, add ToDo's to the list, offer your opinion on several topics or explain how you would propose to solve this problem.

## ToDo

- [ ] Compile an overview of the status quo
  - [ ] Reference existing related issues
  - [ ] Create a list of existing httpd subservices
  - [ ] Create a list of other webservices, which are not implemented httpd subservices
- [ ] Develop a concept for a universal web service definition
  - [ ] Collect what should be included, what should be left out
  - [ ] Discuss how a web service definition could be implemented (regular `services.<name>`, in the style of httpd subservices or something different...)
  - [ ] Define the interface for a web service definition
  - [ ] Implement the interface
- [ ] Test the new web service definition
  - [ ] Investigate the current implementation of web services testing
  - [ ] Implement testing for the web service definition (test per webserver?)
- [ ] Move existing webservices to new web service definition
  - [ ] Create new web service definition for existing httpd subservices
  - [ ] Create web service definition for web services, which are not implemented as a httpd subservice
  - [ ] Deprecate old httpd subservices?
  - [ ] Deprecate old non-httpd web services?

## Related issues
- #6960 mentions having worked on a system, which is more intuitive than the current subservices system
- #18977 proposes the definition of webservices as a regular NixOS service with individual webserver configs being an attribute of that service.
- #19703 wants to implement a NextCloud subservice for lighttpd; the need for a universal web service definition was also mentioned

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22067
